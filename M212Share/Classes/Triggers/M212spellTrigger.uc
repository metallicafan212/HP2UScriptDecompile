//================================================================================
// M212spellTrigger.
// by DivingDeep39
//
// Addresses some nonesense of the original spellTrigger:
// 1) If bInitiallyActive==False, no actor (including spells) can activate it upon touch.
// 2) When turned on by another trigger, it won't send the Event.
//================================================================================

class M212spellTrigger extends spellTrigger;

function bool IsRelevant (Actor Other)
{
	if (  !bInitiallyActive )
	{
		return False;
	}
	
	if ( baseSpell(Other).SpellType == eVulnerableToSpell )
	{
		return True;
	}
	
	return False;
}

state() OtherTriggerToggles
{
	function Trigger (Actor Other, Pawn EventInstigator)
	{
		bInitiallyActive = !bInitiallyActive;
		bProjTarget = !bProjTarget;
	}
}

state() OtherTriggerTurnsOn
{
	function Trigger (Actor Other, Pawn EventInstigator)
	{
		bInitiallyActive = True;
		bProjTarget = True;
	}
}

state() OtherTriggerTurnsOff
{
	function Trigger (Actor Other, Pawn EventInstigator)
	{
		bInitiallyActive = False;
		bProjTarget = False;
	}
}