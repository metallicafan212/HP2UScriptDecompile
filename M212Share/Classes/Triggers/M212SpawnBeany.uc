//================================================================================
// M212SpawnBeany.
// by DivingDeep39
//
// Meant for spawning beans while choosing their gravity, spawn particles and sound.
//================================================================================

class M212SpawnBeany extends Triggers;

// DD39: bBeanFloat: If True, spawned bean won't fall and will always spin
var() bool bBeanFloat;

// DD39: bBeanSpinOnGround: If True, spawned bean will spin if bBeanFloat is False
var() bool bBeanSpinOnGround;

// DD39: SpawnParticles: Displays a chosen particle emitter when the bean spawns (It will not attach to the bean)
var() Class<ParticleFX> SpawnParticles;

// DD39: bSpawnPartclRand: If True, a random particle effect spawns
var() bool bSpawnPartclRand;

// DD39: SpawnTag: Insert a custom Tag for the spawned bean
var() name SpawnTag;

// DD39: SpawnSoundFX: Plays a chosen sound when the bean spawns
var() Sound SpawnSoundFX;

// DD39: bSpawnSoundRand: If True, a random sound plays when the bean spawns 
var() bool bSpawnSoundRand;

// DD39: bMakeBeanPersistent: If True, the bean will persist in the level after exiting until it gets collected.
// DD39: If False, the bean will not persist in the level after after exiting.
var() bool bMakeBeanPersistent;

//DD39: SpawnSkin: Displays a custom bean texture
var() Material SpawnSkin;

// Metallicafan212:	Number to spawn
var() int CountToSpawn;

var(M212SpawnBeanyThrow) bool bThrowBean;
var(M212SpawnBeanyThrow) bool bKeepingTryingSpawnZOnly;
var(M212SpawnBeanyThrow) float fVelocityModifier;
var(M212SpawnBeanyThrow) float fAdditionalZVelocity;

function Trigger (Actor Other, Pawn Instigator)
{
	local Actor SpawnedBean;
	local Vector Vel;
	
	local int i;
	
	// Metallicafan212: Spawn multiple
	for(i = 0; i < CountToSpawn; i++)
	{
		if ( !bSpawnPartclRand )
		{
			FancySpawn(SpawnParticles,,,Location,,);
		} 
		else 
		{
			switch (Rand(3))
			{
				case 0:
					Spawn(Class'Spawn_flash_1',,,Location,,);
					break;
				
				case 1:
					Spawn(Class'Spawn_flash_2',,,Location,,);
					break;
		  
				case 2:
					Spawn(Class'Spawn_flash_3',,,Location,,);
					break;
			}
		}
		
		if ( !bSpawnSoundRand )
		{
			PlaySound( SpawnSoundFX );
		} 
		else 
		{
			switch (Rand(3))
			{
				case 0:
					PlaySound(Sound'spawn_bean01');
					break;
		  
				case 1:
					PlaySound(Sound'spawn_bean02');
					break;
		  
				case 2:
					PlaySound(Sound'spawn_bean03');
					break;
			}
		}
	  
		SpawnedBean = FancySpawn(Class'HGame.Jellybean',,SpawnTag,Location,,bKeepingTryingSpawnZOnly);
		
		if ( !bMakeBeanPersistent )
		{
			SpawnedBean.bPersistent = False;
		}
	  
		if ( bBeanFloat )
		{
			// DD39: If !bThrowBean, set Physics to Falling as it will be set to it eventually
			if ( !bThrowBean )
			{
				SpawnedBean.SetPhysics(PHYS_None);
			} 
			else 
			{
				SpawnedBean.SetPhysics(PHYS_Falling);
			}
		}
		
		if ( SpawnSkin != None )
		{
			// Metallicafan212:	The skin var is not intended to be used, it's a legacy var that might be removed or broken at any moment
			//					The only game that has ever used it (correctly) is Unreal98
			//SpawnedBean.Skin
			SpawnedBean.Skins[0] = SpawnSkin;
		}
	  
		if ( bBeanSpinOnGround )
		{
			SpawnedBean.bRotateToDesired = False;
		} 
		else 
		{
			SpawnedBean.bRotateToDesired = True;
		}
	  
		if ( bThrowBean )
		{
			Vel.X 					= 96.0 - 32 + Rand(64);
			Vel.Y 					= 0.0;
			Vel.Z 					= 40.0 + fAdditionalZVelocity;
			Vel 					= Vel >> Rotation;
			SpawnedBean.Velocity 	= Vel * fVelocityModifier;
			//DD39: Set physics earlier
			//SpawnedObject.SetPhysics(PHYS_Falling);
		}
	}
}

defaultproperties
{
    // DD39: Floating is enabled by default
	bBeanFloat=True
	
	// DD39: Persistence is True by default as per base behaviour
	bMakeBeanPersistent=True;
	
	// DD39: Spawned bean's tag is 'Jellybean' by default
	SpawnTag="Jellybean"
	
	fVelocityModifier=1.00

	Style=STY_Masked
	
    Texture=Texture'SthingE'
	
	CountToSpawn=1
}
