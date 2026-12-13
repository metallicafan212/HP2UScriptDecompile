// Metallicafan212:	A trigger that looks for events to be triggered in the exact same order otherwise it resets

class M212OrderedPuzzleTrigger extends Trigger;

// Metallicafan212:	Struct to hold the ordered events
struct OrderedEvent
{
	var()	name 	PuzEvent;
	var()	bool	bTriggered;
};

// Metallicafan212:	Array of events that have to occure in order to trigger us
var()		Array<OrderedEvent>	PuzzleEvents;

// Metallicafan212:	Array of invalid events to listen to
//					These will reset the events to default immediatly
var()		Array<name>			InvalidEvents;

// Metallicafan212:	Optional vaid sound to play when the final event is triggered
var()		Sound				ValidSound;

// Metallicafan212:	Optional invalid sound to play when the player does something wrong
var()		Sound				InvalidSound;

var			int					CurEventIndex;

event PostBeginPlay()
{
	Super.PostBeginPlay();
	
	// Metallicafan212:	Reset now so the user doesn't fuck up the trigger
	CurEventIndex = 0;
}

// Metallicafan212:	This is what other triggers call to check us
event OnOtherEvent(Pawn Instigator, name InEvent)
{
	// Metallicafan212:	This is called when a slave gets triggered
	//					Find if it's invalid first
	local int i;
	
	local bool bInvalid;
	
	bInvalid = false;
	
	Log("Called on other event! InEvent " $ InEvent);
	
	
	for(i = 0; i < InvalidEvents.Length; i++)
	{
		if(InvalidEvents[i] == InEvent)
		{
			bInvalid = true;
			break;
		}
	}
	
	// Metallicafan212:	Now check if we're not invalid yet
	if(!bInvalid)
	{	
		// Metallicafan212:	Use the current event index to make this easy
		if(PuzzleEvents[CurEventIndex].PuzEvent != InEvent)
		{
			Log("Event " $ InEvent $ " does not match event " $ PuzzleEvents[CurEventIndex].PuzEvent $ " at index " $ CurEventIndex $ "!");
			// Metallicafan212:	Invalid event, triggered out of order
			bInvalid = true;
		}
		else
		{
			// Metallicafan212:	Valid, set the event to triggered
			PuzzleEvents[CurEventIndex++].bTriggered = true;
		}
	}
	
	// Metallicafan212:	Reset if invalid
	if(bInvalid)
	{
		// Metallicafan212:	Play the sound if not none
		if(InvalidSound != None)
		{
			Instigator.PlaySound(InvalidSound, SLOT_Interface); 
		}
		
		// Metallicafan212:	Now reset all the events
		curEventIndex = 0;
		
		for(i = 0; i < PuzzleEvents.Length; i++)
		{
			PuzzleEvents[i].bTriggered = false;
		}
	}
	else
	{
		// Metallicafan212:	Check if we're done
		if(curEventIndex == PuzzleEvents.Length)
		{
			// Metallicafan212:	Trigger the event!
			if(bTriggerOnceOnly)
			{
				// Metallicafan212:	Disable this function now if so
				Disable('OnOtherEvent');
			}
			else
			{
				// Metallicafan212:	Reset
				curEventIndex = 0;
			}
			
			// Metallicafan212:	Now do the sound if it's not none
			if(ValidSound != none)
			{
				Instigator.PlaySound(ValidSound, SLOT_Interface); 
			}
			
			// Metallicafan212:	Now do our event
			TriggerEvent(Event, Instigator, Instigator);
			
		}
	}
}

function Activate( actor Other, pawn Instigator )
{
	// Metallicafan212:	We do NOT work like other triggers
	//					We're a master and we trigger our own event
	//					We don't get triggered on touch or other event
}