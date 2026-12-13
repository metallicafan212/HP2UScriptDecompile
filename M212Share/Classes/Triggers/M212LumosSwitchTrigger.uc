//================================================================================
// M212LumosSwitchTrigger.
// by DivingDeep39 & Omega
//
// Turns on, off, or toggles Lumos in Harry.
// Meant to overcome the Message Trigger fuckery.
//================================================================================

class M212LumosSwitchTrigger extends Trigger;

//DD39: bLumosOn = Turns on Lumos
var() bool bLumosOn;

//DD39: bLumosOff = Turns off Lumos
var() bool bLumosOff;

//DD39: bLumosToggle = Turns Lumos from On to Off and vice versa
var() bool bLumosToggle;

//DD39: bMakeInfinite = Makes Lumos last forever when it turns on
var() bool bMakeInfinite;

//DD39: bMakeInfiniteOff = Makes Infinite Lumos wear off as normal
var() bool bMakeInfiniteOff;

//DD39: bMakeSpecialLitOn = Makes Lumos affect Special Lit surfaces
var(M212LumosSwitchTrigSpecialLit) bool bMakeSpecialLitOn;

//DD39: bMakeSpecialLitOff = Makes Lumos NOT affect Special Lit surfaces
var(M212LumosSwitchTrigSpecialLit) bool bMakeSpecialLitOff;

//DD39: bMakeSpecialLitToggle = Turns bSpecialLit in Lumos from False to True and vice versa
var(M212LumosSwitchTrigSpecialLit) bool bMakeSpecialLitToggle;

//DD39: bSetSpecialLitChannel = Allows/disallows changing SpecialLitChannel in Lumos
var(M212LumosSwitchTrigSpecialLit) bool bSetSpecialLitChannel;

//DD39: SpecialLitChannelValue = Enter the desired SpecialLitChannel to set in Lumos
var(M212LumosSwitchTrigSpecialLit) int SpecialLitChannelValue;

//DD39: bPlaySound = Plays spell's fire-up sound effect when turning on
var() bool bPlaySound;

//DD39: bSaySpell = Harry speaks the incantation line when turning on
var() bool bSaySpell;

var harry PlayerHarry;
var baseWand Wand;
var LumosLight TheLumosLight;


event PreBeginPlay()
{
	Super.PreBeginPlay();
  
	PlayerHarry = harry(Level.PlayerHarryActor);
}

function Activate(Actor Other, Pawn Instigator)
{
	local Actor A;
  
	Wand = BaseWand(PlayerHarry.Weapon);
	TheLumosLight = Wand.TheLumosLight;
  
	if ( bLumosOn && !bLumosToggle )
	{
		if ( bSaySpell )
		{
			PlayerHarry.PlayIncantationEmoteSound(SPELL_Lumos);
		}
	
		TheLumosLight.TurnOn();
		
		if ( bMakeInfinite )
		{
			TheLumosLight.bInfiniteLumos = True;
		}
	
		if ( bPlaySound )
		{
			PlayerHarry.PlaySpellCastSound(SPELL_Lumos);
		}
	}
  
	if ( bLumosOff && !bLumosToggle )
	{
		TheLumosLight.TurnOff();
	}
  
	if ( bLumosToggle )
	{
		if ( TheLumosLight.bLumosOn )
		{
			TheLumosLight.TurnOff();
		} 
		else 
		{
			if ( bSaySpell )
			{
				PlayerHarry.PlayIncantationEmoteSound(SPELL_Lumos);
			}
	  
			TheLumosLight.TurnOn();
	  
			if ( bMakeInfinite )
			{
				TheLumosLight.bInfiniteLumos = True;
			}
	  
			if ( bPlaySound )
			{
				PlayerHarry.PlaySpellCastSound(SPELL_Lumos);
			}
		}
	}
	
	if ( bMakeSpecialLitOn && !bMakeSpecialLitToggle )
	{
		TheLumosLight.bSpecialLit = True;
	}
	
	if ( bMakeSpecialLitOff && !bMakeSpecialLitToggle )
	{
		TheLumosLight.bSpecialLit = False;
	}
	
	if ( bMakeSpecialLitToggle )
	{
		if ( TheLumosLight.bSpecialLit == False )
		{
			TheLumosLight.bSpecialLit = True;
		} 
		else 
		{
			TheLumosLight.bSpecialLit = False;
		}
	}
	
	if ( bSetSpecialLitChannel )
	{
		TheLumosLight.SpecialLitChannel = SpecialLitChannelValue;
	}

	if ( bMakeInfiniteOff && !bMakeInfinite )
	{
		TheLumosLight.bInfiniteLumos = False;
	}
  
	if( Message != "" )
	{
		Instigator.ClientMessage( Message );
	}
}