// Metallicafan212:	This trigger tracks when a flush command is called in the engine, and then triggers if Harry is touching us
class M212FlushTrigger based on Trigger;

event PostBeginPlay()
{
	Super.PostBeginPlay();
	
	// Metallicafan212:	Add it to the list of actors to notify about a flush
	Level.AddFlushTracker(self);
}

// Metallicafan212:	Sample OnEngineFlush event
//					Called for each engine flush
event OnEngineFlush()
{
	local Harry H;
	
	// Metallicafan212:	Implicitly test that Harry is touching us
	foreach TouchingActors(class'Harry', H)
	{
		break;
	}
	
	if(H != none)
	{
		// Metallicafan212:	Do the funny
		TriggerEvent(Event, self, none);
	}
}

function Activate( actor Other, pawn Instigator )
{
	// Metallicafan212:	This does not work like a normal trigger, so we intentionally blank the activate function
}