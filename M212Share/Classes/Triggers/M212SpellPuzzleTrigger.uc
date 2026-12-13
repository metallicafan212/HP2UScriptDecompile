// Metallicafan212:	Custom slave trigger to trigger the Ordered Puzzle Trigger
class M212SpellPuzzleTrigger extends SpellTrigger;

var		M212OrderedPuzzleTrigger	Master;
var()	name						MasterName;

// Metallicafan212:					Time to wait between calls
var()	Float						TimeOut;

// Metallicafan212:					Time last called
var		Float						LastCall;

event PostBeginPlay()
{
	// Super it
	super.PostBeginPlay();
	
	// Metallicafan212:	Now find our master
	foreach AllActors(class'M212OrderedPuzzleTrigger', Master, MasterName)
	{
		break;
	}
}

function Activate( actor Other, pawn Instigator )
{	
	// Metallicafan212:	Only call our master
	if(Master != None && Level.TimeSeconds >= LastCall + TimeOut)
	{
		LastCall = Level.TimeSeconds;
		Master.OnOtherEvent(Instigator, Event);
	}
}

DefaultProperties
{
	Timeout=0.5
}