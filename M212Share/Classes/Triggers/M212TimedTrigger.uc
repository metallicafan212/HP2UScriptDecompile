// Metallicafan212:	Simple trigger that fires off a starting event when triggered, waits a configured time, and then fires the ending trigger
class M212TimedTrigger based on Trigger;

var() float TrigWaitingTime;
var() name	StartingEvent;
var() name 	EndingEvent;

var 	bool 	bDoTrigTimer;
var  	float	TrigTimer;

event Tick(float DeltaTime)
{
	super.Tick(DeltaTime);
	
	// Metallicafan212:	If it's been activated, run the countdown
	if(bDoTrigTimer)
	{
		TrigTimer -= DeltaTime;
		
		if(TrigTimer <= 0.0)
		{
			TriggerEvent(EndingEvent, self, none);
			bDoTrigTimer = false;
		}
	}
}

function Activate( actor Other, pawn Instigator )
{
	Super.Activate(Other, Instigator);
	
	// Metallicafan212:	Set the timer
	TrigTimer = TrigWaitingTime;
	
	// Metallicafan212:	Only do the starting event when we first get triggered
	if(!bDoTrigTimer)
	{
		bDoTrigTimer = true;
		
		TriggerEvent(StartingEvent, self, none);
	}
}