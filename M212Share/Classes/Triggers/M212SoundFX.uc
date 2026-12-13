//==============================================================================================
// M212SoundFX
// by DivingDeep39
//
// Since the original SpecialEvent/Sound_FX is busted (thanks to Epic),
// this new trigger allows you to play sounds and ambient sounds on either the trigger or Harry.
// Set the InitialState in Object to change the type of sound to play and where.
//==============================================================================================
class M212SoundFX extends Triggers;

var() Sound			SFXSound;
var() float			SFXRadius;
var() float			SFXVolume;
var() float			SFXPitch;
var() float			SFXRadiusConvDivisor;	// Converts SFXRadius from float to byte when AmbientSound plays ( SFXRadius/SFXRadiusConvDivisor )

var() bool			bSFXLoop;	// If True, the sound loops
var() bool			bUseSFXParameters;	// If True, SFXRadius, SFXVolume, and SFXPitch are used.  Ignored otherwise.
var() bool			bTriggerStopsSFX;	// If True, if the sound is playing, it will stop when triggered again

var harry PlayerHarry;

var byte SavedPlayerRadius;
var byte SavedPlayerVolume;
var byte SavedPlayerPitch;


event PreBeginPlay()
{
	Super.PreBeginPlay();
	PlayerHarry = harry(Level.PlayerHarryActor);
	SavedPlayerRadius = PlayerHarry.SoundRadius;
	SavedPlayerVolume = PlayerHarry.SoundVolume;
	SavedPlayerPitch = PlayerHarry.SoundPitch;
}

state() PlaySoundEffect
{
	event Trigger( actor Other, pawn EventInstigator )
	{		
		// If sound is playing, stop it
		if ( SoundSlotOccupied(SLOT_Misc) && bTriggerStopsSFX )
		{
			StopSound(SFXSound);
			return;
		}
		
		if (bUseSFXParameters)
		{
			PlaySound(SFXSound,,SFXVolume,,SFXRadius,SFXPitch,,bSFXLoop);
		}
		else
		{
			PlaySound( SFXSound );
		}
	}
}

state() PlayerPlaySoundEffect
{
	event Trigger( actor Other, pawn EventInstigator )
	{
		// If sound is playing, stop it
		// Note: Sound will stop if Harry starts aiming
		if ( PlayerHarry.SoundSlotOccupied(SLOT_Misc) && bTriggerStopsSFX )
		{
			PlayerHarry.StopSound(SFXSound);
			return;
		}
		
		if ( bUseSFXParameters )
		{
			PlayerHarry.PlaySound(SFXSound,,SFXVolume,,SFXRadius,SFXPitch,,bSFXLoop);
		}
		else
		{
			PlayerHarry.PlaySound( SFXSound );
		}
	}
}

state() PlayAmbientSoundEffect
{
	event Trigger( actor Other, pawn EventInstigator )
	{	
		// If Ambient Sound is playing, clear the var to stop it
		if ( AmbientSound == SFXSound && bTriggerStopsSFX )
		{
			AmbientSound = None;
			return;
		}
		
		if (bUseSFXParameters)
		{
			if ( (SFXRadius / SFXRadiusConvDivisor) < 255 )
			{
				SoundRadius	= (SFXRadius / SFXRadiusConvDivisor);
			}
			else
			{
				SoundRadius = 255;
			}
			
			if ( (SFXVolume * 128.0) < 255 )
			{
				SoundVolume	= (SFXVolume * 128.0);
			}
			else
			{
				SoundVolume = 255;
			}
			
			if ( (SFXPitch * 64.0) < 255 )
			{
				SoundPitch = (SFXPitch * 64.0);
			}
			else
			{
				SoundPitch = 255;
			}
		}
		
		AmbientSound = SFXSound;
	}
}

state() PlayerPlayAmbientSoundEffect
{
	event Trigger( actor Other, pawn EventInstigator )
	{
		// If Ambient Sound is playing, clear the var to stop it
		// and reset Harry's sound vars
		if ( PlayerHarry.AmbientSound == SFXSound && bTriggerStopsSFX )
		{
			PlayerHarry.AmbientSound = None;
			
			if ( bUseSFXParameters )
			{
				PlayerHarry.SoundRadius = SavedPlayerRadius;
				PlayerHarry.SoundVolume = SavedPlayerVolume;
				PlayerHarry.SoundPitch = SavedPlayerPitch;
			}
			return;
		}
		
		if (bUseSFXParameters)
		{
			if ( (SFXRadius / SFXRadiusConvDivisor) < 255 )
			{
				PlayerHarry.SoundRadius = (SFXRadius / SFXRadiusConvDivisor);
			}
			else
			{
				PlayerHarry.SoundRadius = 255;
			}
			
			if ( (SFXVolume * 128.0) < 255 )
			{
				PlayerHarry.SoundVolume = (SFXVolume * 128.0);
			}
			else
			{
				PlayerHarry.SoundVolume = 255;
			}
			
			if ( (SFXPitch * 64.0) < 255 )
			{
				PlayerHarry.SoundPitch = (SFXPitch * 64.0);
			}
			else
			{
				PlayerHarry.SoundPitch = 255;
			}		
		}
		
		PlayerHarry.AmbientSound = SFXSound;
	}
}


defaultproperties
{
	Texture=Texture'Engine.Snd_FX'
	
	SFXRadius=1024.0
	
	SFXVolume=1.0
	
	SFXPitch=1.0
	
	SFXRadiusConvDivisor=32.0
	
	bUseSFXParameters=True
	
	InitialState=PlaySoundEffect
}
