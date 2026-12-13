// Metallicafan212:	Bean that has a random skin on spawn
class M212Bean based on Jellybean;

// Metallicafan212:	Array to contain all the possible bean textures
//					Note that it doesn't check for none
var() Array<Texture> RandSkins;

function PreBeginPlay()
{
	//Super.PreBeginPlay();
	// Metallicafan212:	Skip the normal Jellybean PreBeginPlay 
	Super(HProp).PreBeginPlay();
	
	// Metallicafan212:	Now get a skin
	Skins.Empty();
	Skins.AddItem(RandSkins[Rand(RandSkins.Length)]);
}

DefaultProperties
{
	RandSkins(0)=Texture'skBeanBlueSpotTex0'
	RandSkins(1)=Texture'skJellybeanTex0'
	RandSkins(2)=Texture'skBeanBlackTex0'
	RandSkins(3)=Texture'skBeanPurpleTex0'
	RandSkins(4)=Texture'skBeanRedTex0'
	RandSkins(5)=Texture'skBeanDarkGreenTex0'
	RandSkins(6)=Texture'skBeanBogieTex0'
	RandSkins(7)=Texture'skBlueJellyBeanTex0'
	RandSkins(8)=Texture'skGreenJellyBeanTex0'
	RandSkins(9)=Texture'skGreenPurpleCheckerBeanTex0'
	RandSkins(10)=Texture'skSpottedJellyBeanTex0'
	RandSkins(11)=Texture'skRedBlackStripeBeanTex0'
	RandSkins(12)=Texture'skBeanBrownTex0'
	RandSkins(13)=Texture'skBeanDkBlueTex0'
	RandSkins(14)=Texture'skBeanMauveTex0'
	RandSkins(15)=Texture'skBeanOrngeTex0'
	RandSkins(16)=Texture'skBeanYellowyTex0'
}