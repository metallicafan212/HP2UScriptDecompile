//=============================================================
// M212MoverPuzzleTrigger.
// by DivingDeep39
//
// Ideal for matching a specific grid mover to a specific spot.
// Can also be triggered by any mover with matching Tag.
//=============================================================

class M212MoverPuzzleTrigger extends Trigger;

var (Events) name MoverTag;

function Activate( actor Other, pawn Instigator )
{
	local Actor A;
	local Mover mov;
  
	if ( ( MoverTag != 'None' ) && ( Event != 'None' ) )
	{
		foreach TouchingActors(Class'Mover', mov)
		{
			if ( mov.Tag == MoverTag )
			{
				TriggerEvent(Event,None,None);
		
				if( Message != "" )
				{
					Instigator.ClientMessage( Message );
				}
			}
		}
	}
}

defaultproperties
{
	ClassProximityType=Class'Engine.Mover'
	TriggerType=TT_ClassProximity
	ReTriggerDelay=0.25
}