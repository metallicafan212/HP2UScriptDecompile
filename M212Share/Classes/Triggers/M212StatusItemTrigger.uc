// Metallicafan212:	A trigger that checks a status item before activating
class M212StatusItemTrigger based on Trigger;

enum ECheckType
{
	CT_None,
	CT_GreaterOrEq, 	// Metallicafan212:	>=
	CT_Greater,			// Metallicafan212: >
	CT_Equal,			// Metallicafan212: ==
	CT_Less,			// Metallicafan212:	<
	CT_LessOrEq			// Metallicafan212:	<=
};

// Metallicafan212:	Type of check to preform
var() ECheckType 			ConditionalCheck;

// Metallicafan212:	Status item to check
var() Class<StatusItem>		CheckedItem;
var() Class<StatusGroup>	CheckedGroup;

var() int					CheckedCount;

// Metallicafan212:	Moved the code to a different function, so children can override the behavior
function bool CheckItem(actor Other, pawn Instigator)
{
	// Metallicafan212:	Determine if we need to fire it off
	local bool bActivate;
	local StatusItem SI;
	
	SI = Harry(Level.PlayerHarryActor).ManagerStatus.GetStatusItem(CheckedGroup, CheckedItem);
	
	// Metallicafan212:	If we fail to find it, return outS
	if(SI == None)
	{
		Warn("Status group " $ CheckedGroup.Name $ " and status item " $ CheckedItem.Name $ " is invalid!");
		return false;
	}
	
	switch(ConditionalCheck)
	{
		case CT_GreaterOrEq:
			if(SI.nCount >= CheckedCount)
				bActivate = true;
			break;
			
		case CT_Greater:
			if(SI.nCount > CheckedCount)
				bActivate = true;
			break;
			
		case CT_Equal:
			if(SI.nCount == CheckedCount)
				bActivate = true;
			break;
			
		case CT_Less:
			if(SI.nCount < CheckedCount)
				bActivate = true;
			break;
			
		case CT_LessOrEq:
			if(SI.nCount <= CheckedCount)
				bActivate = true;
			break;
	}
	
	log("Status item condition " $ bActivate);
	
	return bActivate;
}

function Activate( actor Other, pawn Instigator )
{
	log("M212StatusItemTrigger activate");
	if(CheckItem(Other, Instigator))
	{
		log("Triggering event " $ Event);
		
		// Metallicafan212:	Send our event, dumbass...
		TriggerEvent(Event, Other, Instigator);
		
		//super.Activate(other, Instigator);
	}
	else if(bTriggerOnceOnly)
	{
		log("Failed lookup, resetting collision");
		// Metallicafan212:	We need to reset our collision
		SetCollision(Default.bCollideActors);
	}
	else
	{
		log("Failed lookup");
	}
}