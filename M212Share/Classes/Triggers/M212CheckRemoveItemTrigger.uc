// Metallicafan212:	Extension of the StatusItemTrigger that removes the checked count as well
class M212CheckRemoveItemTrigger based on M212StatusItemTrigger;

function bool CheckItem(actor Other, pawn Instigator)
{
	local bool bActivate;
	
	bActivate = Super.CheckItem(Other, Instigator);
	
	// Metallicafan212:	Subtract the amount
	//					Use the manager status just in case someone makes custom behavior
	if(bActivate)
	{
		Harry(Level.PlayerHarryActor).ManagerStatus.IncrementCount(CheckedGroup, CheckedItem, -CheckedCount);
	}
	
	return bActivate;
}