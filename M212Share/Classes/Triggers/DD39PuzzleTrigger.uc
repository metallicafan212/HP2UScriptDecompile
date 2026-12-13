//================================================================================
// DD39PuzzledTrigger.
// by DivingDeep39
//
// extension of the original PuzzleTrigger that allows you to trigger
// anything you wish (cutscenes, triggers, movers, triggerlights, etc.)
// after completing the puzzle.
//================================================================================

class DD39PuzzleTrigger extends PuzzleTrigger;

//DD39: custom bool needed to allow bTriggerOnceOnly
var bool bPuzTriggered;


function MyToggleDoor()
{
	if ( bTriggerOnceOnly && bPuzTriggered )
	{
		return;
	}
  
	if ( Event != 'None' )
	{
		TriggerEvent(Event,None,None);
	
		if ( bTriggerOnceOnly )
		{
			bPuzTriggered = True;
		}
	
		if( Message != "" )
		{
			Instigator.ClientMessage( Message );
		}
	}
}