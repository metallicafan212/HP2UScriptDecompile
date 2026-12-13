// Metallicafan212:	This very simple trigger sets a configured value in the global string map when triggered
class M212SetGlobalString based on Trigger;

// Metallicafan212:	If to use caps
var() bool		bCapitalize;

var() String 	Key;
var() String 	Value;

function Activate( actor Other, pawn Instigator )
{
	local String k;
	local String v;
	
	k = Key;
	v = Value;
	
	log("SetGlobalString triggered, key:" $ k $ " value:" $ v);
	
	if(bCapitalize)
	{
		k = Caps(k);
		v = Caps(v);
	}
	
	Super.Activate(Other, Instigator);
	
	// Metallicafan212:	Set the string
	SetGlobalString(k, v);
}

DefaultProperties
{
	Key="M212"
	Value="Is Based"
}