//=================================================
// M212HideTrigger.
// by DivingDeep39
// 
// Unlike the original hideTrigger, this one can be activated
// upon touch and by an external trigger
//================================================

class M212HideTrigger extends Trigger;

var() bool bUnhide;

function Activate( actor Other, pawn Instigator )
{
	local actor A;
	
	foreach AllActors(class'Actor', A, Event)
	{
		A.bHidden = !bUnHide;
		A.SetCollision(,, !A.bHidden);
		
		if( Message != "" )
		{
			Instigator.ClientMessage( Message );
		}
	}
}