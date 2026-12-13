// Metallicafan212:	This trigger destroys all actors of a given tag

class M212DestroyTrigger extends Trigger;

var()	name 	DestroyTag;
var()	bool	bAllActorsOfTag;

function Activate( actor Other, pawn Instigator )
{
	local actor a;
	// Metallicafan212:	If we have an event, trigger the others?
	super.Activate(Other, Instigator);
	
	// Metallicafan212:	Find all the actors
	foreach allactors(class'Actor', a, DestroyTag)
	{
		a.Destroy();
		
		// Metallicafan212:	Optionally only destroy one of the tag
		if(!bAllActorsOfTag)
			break;
	}
}

DefaultProperties
{
	DestroyTag="Benis"
	bAllActorsOfTag=true
}