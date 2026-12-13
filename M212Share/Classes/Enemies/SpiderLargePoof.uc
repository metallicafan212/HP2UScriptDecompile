// Metallicafan212:	Provided by MaxG
// Edited by DivingDeep39
class SpiderLargePoof extends SpiderLarge;

//DD39: If True, the stunned spider vanishes with particle effects.
//		If False, the stunned spider persists.
var(SpiderLarge) 	bool 			bVanish;
//DD39: If True, the stunned spider's collision blocks Harry.
//		If False, Harry can walk through it.
var(SpiderLarge) 	bool 			bStunnedCollision;

// Metallicafan212:	Allow the landed sound to be configured
var(SpiderLarge)	Sound			LandSound;

// Metallicafan212:	Make the particles configurable
var(SpiderFX)	Class<ParticleFX> 	Destroy1FX;
var(SpiderFX)	Class<ParticleFX>	Destroy2FX;
var(SpiderFX)	float				DestroyFXDuration;

// MaxG: Override and destroy.
state OutForTheCount
{  
    begin:
        eVulnerableToSpell = SPELL_None;
		
        if ( bStunnedCollision )
		{
			SetCollisionSize(15.0,20.0);
		} 
		else 
		{
			SetCollision(False,False,False);
		}
        
        if ( bDoEvent == True )
        {
            if ( Event != 'None' )
			{
				TriggerEvent(Event, self, None);
			}
        }

        Velocity 		= vect(0.00,0.00,0.00);
        Acceleration 	= vect(0.00,0.00,0.00);
        PlayAnim('flippedOver', 1.4);
        Sleep(0.723);
        PlaySound(LandSound, SLOT_None, RandRange(0.9, 1.0),, 200000.0, RandRange(0.81,1.25),,False);
        Sleep(0.5);
        LoopAnim('idleOnBack');

        if ( bVanish )
		{
			Sleep(0.2);
			fxDestroy1ParticleEffect = Spawn(Destroy1FX,,,Location);
			fxDestroy2ParticleEffect = Spawn(Destroy2FX,,,Location);
			Sleep(DestroyFXDuration);
			fxDestroy1ParticleEffect.Shutdown();
			fxDestroy2ParticleEffect.Shutdown();
			Sleep(0.05);
			Destroy();
		}
}

defaultproperties
{
	bVanish=True
  
	bStunnedCollision=True
	
	Destroy1FX=Class'WebFx'
	Destroy2FX=Class'WebDust'
	LandSound=Sound'SPI_large_LandOnBack'
	DestroyFXDuration=0.1
}