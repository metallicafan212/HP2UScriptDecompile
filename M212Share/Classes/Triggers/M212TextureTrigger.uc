// Metallicafan212:	Simple trigger to set the skins array on specific actors
class M212TextureTrigger based on Trigger;

const NumOfStructs = 16;

struct M212ApplyTex
{
	var() Name 				ActorTag;
	var() Array<Material> 	ActorSkins;
};

var() M212ApplyTex 			ActorsToSkin[NumOfStructs];

function Activate( actor Other, pawn Instigator )
{
	local actor 		a;
	local int 			i;
	local M212ApplyTex 	T;
	
	Super.Activate(Other, Instigator);
	
	for(i = 0; i < NumOfStructs; i++)
	{
		T = ActorsToSkin[i];
		
		if(T.ActorTag == '')
			continue;
		
		// Metallicafan212:	Find the actors with that tag, set the material
		foreach AllActors(class'Actor', a, T.ActorTag)
		{			
			log("Skinning actor " $ a);
			// Metallicafan212:	Now apply
			A.Skins = T.ActorSkins;
		}
	}
}

DefaultProperties
{
	bDoActionWhenTriggered=true
}