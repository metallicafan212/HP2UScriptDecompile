// Omega: A light that uses kelvin color temperatures to generate its light color
// Algorithms yoinked from: https://tannerhelland.com/2012/09/18/convert-temperature-rgb-algorithm-code.html
// https://gist.github.com/ciembor/1494530
Class M212ColorTemperatureLight based on Light;

// Color Temperature. Expected values are between 1000 K to 40000 K. White is ~6500-6600. Below 1000 is great if you like the color magenta
var() float ColorTemperature;

// If we should calculate brightness automatically. I wouldn't recommend using this as-is, Unreal lightmaps have a tendency to get quite bright
var() bool bUseBrightness;

// Not actually used for anything but to see the resulting RGB values
var() color OutputColor;

// Omega: Convert a color temperature to an RGB value
// From the original author:
/*Start with a temperature, in Kelvin, somewhere between 1000 and 40000.  (Other values may work,
 but I can't make any promises about the quality of the algorithm's estimates above 40000 K.) */
function Color GetColorFromTemperature()
{
    local Color c;
    local float r,g,b, Temperature;

    Temperature = ColorTemperature / 100.0;

    // r and g behavior
    if(Temperature <= 66.0)
    {
        r = 255.0;

        g = fclamp(99.4708025861 * Loge(Temperature) - 161.1195681661, 0.0, 255.0);
    }
    else
    {
        r = fclamp(329.698727446 * ((Temperature - 60.0) ** -0.1332047592), 0.0, 255.0);
        
        g = fclamp(288.1221695283 * ((Temperature - 60.0) ** -0.0755148492), 0.0, 255.0);
    }

    // b behavior
    if(Temperature >= 66.0)
    {
        b = 255.0;
    }
    else
    {
        b = fclamp(138.5177312231 * Loge(Temperature - 10.0) - 305.0447927307, 0.0, 255.0);
    }

    c.r = r;
    c.g = g;
    c.b = b;

    return c;
}

// Omega: Convert RGB to Unreal HSL (Basically regular HSL except S is backwards)
function RGBToHSL(float r, float g, float b, out float h, out float s, out float l)
{
    local float cmax, cmin, d;

    r /= 255.0;
    g /= 255.0;
    b /= 255.0;

    cmax = fmax(fmax(r, g), b);
    cmin = fmin(fmin(r, g), b);

    h = (cmax + cmin) * 0.5;
    s = h;
    l = h;

    if(cmax == cmin)
    {
        // achromatic
        h = 0;
        s = 1.0;
    }
    else
    {
        d = cmax - cmin;

        s = 1.0 - ((l > 0.5) ? d / (2.0 - d) : d / (cmax + cmin));

        if(cmax == r)
        {
            h = (g - b) / d + (g < b ? 6.0 : 0.0);
        }
        else if(cmax == g)
        {
            h = (b - r) / d + 2.0;
        }
        else if(cmax == b)
        {
            h = (r - g) / d + 4.0;
        }

        h /= 6.0;
    }

    h *= 255.0;
    s *= 255.0;
    l *= 255.0;
}

event EditorPreRender(Canvas C, bool bRealtime, bool bOrtho, int RenderMode)
{
    local color t;

    local float h, s, l;

    // Omega: Get our color, then convert it;
    t = GetColorFromTemperature();

    OutputColor = t;

    RGBToHSL(t.r, t.g, t.b, h, s, l);

    if(bUseBrightness)
    {
        // Omega: Unreal lightmaps are * 2
        LightBrightness = l * 0.5;
    }

    LightHue = h;
    LightSaturation = s;
}

defaultproperties
{
    ColorTemperature=1500
}