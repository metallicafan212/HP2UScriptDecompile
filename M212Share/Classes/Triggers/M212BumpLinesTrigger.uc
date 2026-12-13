// =========================================================================================================
//	M212BumpLinesTrigger.
//	by DivingDeep39
//
//	Allows to set all the variables related to BumpLines on (a) HChar actor(s) (Tag-based).
// =========================================================================================================

class M212BumpLinesTrigger extends Trigger;

enum ESetBool
{
	ignore,
	set_False,
	set_True
};

var(Events) name CharacterTag;

var() ESetBool bBumpCaptureHarry;
var() ESetBool bDoRandomBumpLine;
var() ESetBool bUseBumpLine;

var() string setBumpLineSet;
var() string setBumpLineSetPrefix;
var() string setBumpSetFile;
var() string setLocalizationFile;
var() string setPackage;
var() string setSection;


function Activate( Actor Other, Pawn Instigator )
{
	local HChar HCharActor;
	
	if ( CharacterTag != '' )
	{
		Super.Activate(Other, Instigator);
	
		ForEach AllActors(Class'HChar',HCharActor,CharacterTag)
		{
			if ( bUseBumpLine != ignore )
			{
				if ( bUseBumpLine == set_False )
				{
					HCharActor.bUseBumpLine = False;
				}
				else if ( bUseBumpLine == set_True )
				{
					HCharActor.bUseBumpLine = True;
				}
			}

			if ( bBumpCaptureHarry != ignore )
			{
				if ( bBumpCaptureHarry == set_False )
				{
					HCharActor.bBumpCaptureHarry = False;
				}
				else if ( bBumpCaptureHarry == set_True )
				{
					HCharActor.bBumpCaptureHarry = True;
				}
			}
				
			if ( bDoRandomBumpLine != ignore )
			{
				if ( bDoRandomBumpLine == set_False )
				{
					HCharActor.bDoRandomBumpLine = False;
				}
				else if ( bDoRandomBumpLine == set_True )
				{
					HCharActor.bDoRandomBumpLine = True;
				}
			}
			
			if ( setBumpLineSet != "" )
			{
				HCharActor.BumpLineSet = setBumpLineSet;
			}
			
			if ( setBumpLineSetPrefix != "" )
			{
				HCharActor.BumpLineSetPrefix = setBumpLineSetPrefix;
			}
			
			if ( setBumpSetFile != "" )
			{
				HCharActor.BumpSetFile = setBumpSetFile;
			}
			
			if ( setLocalizationFile != "" )
			{
				HCharActor.LocalizationFile = setLocalizationFile;
			}
			
			if ( setPackage != "" )
			{
				HCharActor.Package = setPackage;
			}
			
			if ( setSection != "" )
			{
				HCharActor.Section = setSection;
			}
		}
	}
}

defaultproperties
{
	setBumpSetFile="BumpSet"
	
	setLocalizationFile="BumpDialog"
	
	setPackage="AllDialog"
	
	setSection="All"
}