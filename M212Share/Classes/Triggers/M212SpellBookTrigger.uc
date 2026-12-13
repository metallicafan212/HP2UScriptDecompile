// Metallicafan212:	Simple trigger to either remove Harry's spells or add them back
class M212SpellBookTrigger based on Trigger;

// Metallicafan212:	If to clear the spellbook
var() bool		bClearSpellbook;

// Metallicafan212: Array of spells to add
var() Array<Class<BaseSpell>> SpellsToAdd;

function Activate( actor Other, pawn Instigator )
{
	local Harry Har;
	local int i;
	local int count;
	
	Har = Harry(Level.PlayerHarryActor);
	
	if(Har != None)
	{
		// Metallicafan212: Check if we need to clear the spellbook
		if(bClearSpellbook)
		{
			count = ArrayCount(Har.SpellBook);
			
			for(i = 0; i < count; i++)
			{
				Har.SpellBook[i] = none;
			}
		}
		
		// Metallicafan212: Now add the spells
		if(SpellsToAdd.Length > 0)
		{
			count = SpellsToAdd.Length;
			
			for(i = 0; i < Count; i++)
			{
				// Metallicafan212: Add the spell
				Har.AddToSpellBook(SpellsToAdd[i]);
			}
		}
	}
	
	Super.Activate(Other, Instigator);
	
}

DefaultProperties
{
	bClearSpellbook=false
	SpellsToAdd(0)=Class'spellRictusempra'
	SpellsToAdd(1)=Class'spellSkurge'
	SpellsToAdd(2)=Class'spellSpongify'
	bDoActionWhenTriggered=true
}