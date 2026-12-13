//================================================================================
// M212FlipendoVaseBronze.
//================================================================================

class M212FlipendoVaseBronze extends HFlipendo;

const MAX_SPAWNED_GOODIES= 3;
struct LimitsMaxMin
{
	var() int Max;
	var() int Min;
};

struct SpreadMaxMin
{
	var() float MaxSpread;
	var() float MinSpread;
};

struct SpellHitXY
{
	var() float VectorX;
	var() float VectorY;
};

var(M212VaseGameplay) bool bDestroyable;
var(M212VaseGameplay) bool bGlobalKeyDestroysMe;
var(M212VaseGameplay) bool bRotateToSpellHit;
var(M212VaseGameplay) bool bSecondHitDestroysMe;
var(M212VaseGameplay) string GlobalVaseKey;

var(M212VaseTrigger) bool bSendEventOnceOnly;
var(M212VaseTrigger) bool bSpawnGoodiesWhenTriggered;
var(M212VaseTrigger) SpellHitXY vTriggerHitLocation;

var(M212VaseBase) Class<ParticleFX> BaseParticles;
var(M212VaseBase) Sound BreakSound;
var(M212VaseBase) Mesh brokentypeMesh;
var(M212VaseBase) Class<Actor> ShardType;

var(M212VaseSpawn) Class<Actor> GoodieToSpawn[3];
var(M212VaseSpawn) int GoodiesNumber[3];
var(M212VaseSpawn) LimitsMaxMin Limits;
var(M212VaseSpawn) Vector StartPos;
var(M212VaseSpawn) Vector StartVel;
var(M212VaseSpawn) bool bMakeSpawnPersistent;
var(M212VaseSpawn) bool bSpawnIgnoresCollision;
var(M212VaseSpawn) SpreadMaxMin SpawnSpread;

var bool bInitialized;
var bool bSpawnExactNumbers;
var bool bHitOnce;
var bool bTriggered;
var bool bEventSentOnce;
var int HowManyObjectsToSpawn;
var int RandomNums;
var int CurrentNum;
var int CurrentNum1;
var Rotator rBrokMeshRotation;
var Rotator rSpellHitRotation;

function PreBeginPlay()
{
	Super.PreBeginPlay();
  
	if ( bPersistent )
	{
		// As the broken vase mesh cannot be saved in the persistent actor cache,
		// the vase always displays whole when the player revisits the level.
		// This is why bDestroyable will set to True automatically, as destroyed actors
		// persist throughout the game progression.
		// Not good coding practice, I know, but it might save users a headache.
		bDestroyable = True;
	}
}

function PostBeginPlay()
{
	local int I;

	Super.PostBeginPlay();
	
	if ( !bInitialized )
	{
		bInitialized = True;
	}
	
	HowManyObjectsToSpawn = 0;
	
	// You can spawn up to 3 different actors.
	for(I = 0; I < MAX_SPAWNED_GOODIES; I++)
	{
		if ( GoodieToSpawn[I] == None )
		{
			break;
		}
	}
	
	HowManyObjectsToSpawn = I;
	
	// Each different actor can be spawned in the quantity you desire.
	// If GoodiesNumber[I] is 0, it will spawn the quantity set in Limits (see 'waitforspell' state).
	for(I = 0; I < MAX_SPAWNED_GOODIES; I++)
	{
		if ( GoodiesNumber[I] != 0 )
		{
			bSpawnExactNumbers = True;
		}
	}
}

auto state waitforspell
{  
	// An external actor sends an event to the vase and triggers it.
	function Trigger (Actor Other, Pawn EventInstigator)
	{		
		local Vector tempHitLoc;
		
		bTriggered = True;
		
		// If bRotateToSpellHit is True and you set vectors for vTriggerHitLocation,
		// the vase will "fake" a spell hit towards the location you set
		// (about bRotateToSpellHit, read HandleSpellFlipendo function).
		tempHitLoc = Location;
		tempHitLoc.X += vTriggerHitLocation.VectorX;
		tempHitLoc.Y += vTriggerHitLocation.VectorY;
		
		HandleSpellFlipendo([vHitLocation]tempHitLoc);
	}
	
	function ProcessEvent()
	{
		// If bSendEventOnceOnly is True, the vase will send the event only the first time.
		if ( Event != '' && !bEventSentOnce )
		{
			TriggerEvent(Event,self,None);
						
			if ( bSendEventOnceOnly )
			{
				bEventSentOnce = True;
			}
		}
	}
  
	function bool HandleSpellFlipendo (optional baseSpell spell, optional Vector vHitLocation)
	{
		local Vector Dir;
		local Rotator NewRot;
		local Rotator tempRot;
		local actor NewSpawn;
	
		ProcessEvent();
	
		if ( eVulnerableToSpell == SPELL_Flipendo )
		{
			Super.HandleSpellFlipendo(spell,vHitLocation);
				
			// Run this code only the first time and only if bRotateToSpellHit is True.
			if ( bRotateToSpellHit && !bHitOnce)
			{
				rSpellHitRotation = rotator((vHitLocation - Location) * vect(1.00,1.00,0.00));
				rBrokMeshRotation = rotator((Location - vHitLocation) * vect(1.00,1.00,0.00));
			}
				
			Dir.X = 20.0;
			Dir.Y = 0.0;
			Dir.Z = 0.0;
			Dir = Dir >> Rotation;
			Dir = Dir + Location;
				
			PlaySound(BreakSound, SLOT_Misc, , true);
				
			if ( BaseParticles != None )
			{
				NewSpawn = Spawn(BaseParticles,,,Dir,rot(0,0,0));
			}
			
			// Run this code only the first time.
			if ( !bHitOnce )
			{
				ProcessGoodies();
				SetGlobalVaseKey();
			}
			
			// Spawn vase shards
			Dir.X = 100;
			Dir.Y = 0;
			Dir.Z = 0;
			Dir = Dir >> Rotation;
			Dir = Dir + Location;
			NewSpawn=spawn(ShardType,,, Dir, Rotation);
			NewSpawn=spawn(ShardType,,, Dir, Rotation);
			NewSpawn=spawn(ShardType,,, Dir, Rotation);
			NewSpawn=spawn(ShardType,,, Dir, Rotation);
			NewSpawn=spawn(ShardType,,, Dir, Rotation);
			NewSpawn=spawn(ShardType,,, Dir, Rotation);
	
			// If bDestroyable is False, then swap the mesh to the broken one.
			if ( !bDestroyable && !bHitOnce )
			{
				// If bRotateToSpellHit is True, the broken vase mesh will face the direction the spell hit.
				// If False, it will face the direction the user set in the editor (Rotation).
				if ( bRotateToSpellHit )
				{
					NewRot = rBrokMeshRotation;
				}
				else
				{
					tempRot.Yaw += 32768.0;
					NewRot = Rotation + tempRot;
				}
				
				SetRotation(NewRot);
				Mesh = brokentypeMesh;
				
				// If the user wants the broken vase to be destroyed on a second Flipendo hit (like the stock code), 
				// bSecondHitDestroysMe should be True. If left to False, it won't take any more Flipendo spell.
				// Note, if bDestroyable is True the vase will destroy completely.
				if ( !bSecondHitDestroysMe )
				{
					eVulnerableToSpell = SPELL_None;
				}
				
				bHitOnce = True;
			} 
			else if ( bDestroyable || ( bHitOnce && bSecondHitDestroysMe ) ) // If bDestroyable is True OR if the vase was hit once and bSecondHitDestroysMe is True, then destroy it from the level.
			{
				GoToState('Broken');
			}
			
			return True;
		}
	}
	
	function ProcessGoodies()
	{
		// If you want the vase to spawn goodies when triggered,
		// set bSpawnGoodiesWhenTriggered to True.
		if ( bTriggered && !bSpawnGoodiesWhenTriggered )
		{
			return;
		}
		
		if ( HowManyObjectsToSpawn <= 0 )
		{
			return;
		}
		
		// Limits the number of GoodiesNumber to spawn.
		if ( Limits.Min >= Limits.Max )
		{
			// If the Min value is greater or equal to the Max value , then the Limit number is fixed.
			RandomNums = Limits.Min;
		} 
		else // If the Min value is less than the Max value, then the Limit is a random number between the Min and Max value.
		{
			RandomNums = RandRange(Limits.Min,Limits.Max);
		}
					
		// If GoodiesNumber was set to 0, then it will spawn the number RandomNums set in Limits.
		if (  !bSpawnExactNumbers )
		{
			for(CurrentNum = 0; CurrentNum < RandomNums; CurrentNum++)
			{
				SpawnObject(-1);
			}
		}
		else // If GoodiesNumber was set to above 0, then it will spawn the exact number set.
		{
			for(CurrentNum = 0; CurrentNum < MAX_SPAWNED_GOODIES; CurrentNum++)
			{
				for(CurrentNum1 = 0; CurrentNum1 < GoodiesNumber[CurrentNum]; CurrentNum1++)
				{
					SpawnObject(CurrentNum);
				}
			}
		}
	}
	
	begin:
		CheckGlobalVaseKey();
}

state Broken
{ 
	begin:
		Destroy();
}

function SpawnObject (int Index)
{
	local Vector Dir;
	local Vector Vel;
	local Actor newSpawn;
	local int bNum;
	local Vector V;
	local Vector N;
	local float Length;
	local float angle;

	// Don't spawn anything if no goodies were set.
	if ( HowManyObjectsToSpawn <= 0 )
	{
		return;
	}
	
	N = vector(Rotation);
	N.Z = 0.0;
	
	while(True)
	{
		angle = RandRange(0.0,6.28319979);
		V.X = Cos(angle);
		V.Y = Sin(angle);
		V.Z = 0.0;
    
		if ( (N.X == 0.0) && (N.Y == 0.0) )
		{
			break;
		}
		
		if ( (V Dot N) / VSize2D(N) > 0.69999999 )
		{
			break;
		}
	}
  
	// Sets the spawning spread between a Min and a Max value.
	Length = RandRange(SpawnSpread.MinSpread,SpawnSpread.MaxSpread);
	Vel.X = Length * Cos(angle);
	Vel.Y = Length * Sin(angle);
	Vel.Z = 100.0 + FRand() * 100;
	
	// If bRotateToSpellHit is True, the goodie will spawn towards the spell hit location.
	// If False, spawn towards the vase direction (Rotation).
	if ( bRotateToSpellHit )
	{
		Vel = Vel >> rSpellHitRotation;
	}
  
	// Sets the starting position of where the goodie will spawn.
	Dir = StartPos;
	Dir = Dir >> Rotation;
	Dir = Dir + Location;
	
	if ( Index < 0 )
	{
		// If bSpawnIgnoresCollision is True, goodies spawning in the same location won't collide with each other.
		newSpawn = Spawn(GoodieToSpawn[Rand(HowManyObjectsToSpawn)],[SpawnLocation]Dir,[bNoCollisionFail]bSpawnIgnoresCollision);
	} 
	else 
	{
		newSpawn = Spawn(GoodieToSpawn[Index],[SpawnLocation]Dir,[bNoCollisionFail]bSpawnIgnoresCollision);
	}
	
	// Sets the starting velocity to which the goodie will drop.
	if ( (StartVel.X == 0) && (StartVel.Y == 0) && (StartVel.Z == 0) )
	{
		newSpawn.Velocity = Vel;
	} 
	else 
	{
		newSpawn.Velocity = StartVel;
	}
	
	newSpawn.SetPhysics(PHYS_Falling);
	
	// If bMakeSpawnPersistent is True, the goodie (if not collected/destroyed) will persist throughout the game upon revisiting.
	newSpawn.bPersistent = bMakeSpawnPersistent;
}


//DD39: Added function to set the global key. Allows you to trigger contextual events in the current map and/or in different ones.
function SetGlobalVaseKey()
{
	if ( GlobalVaseKey != "" )
	{
		SetGlobalBool(GlobalVaseKey,true);
	}
}

//DD39: Added function to get the global key. Allows you to trigger contextual events in the current map and/or in different ones.
function CheckGlobalVaseKey()
{
	// If a Global String matches the GlobalVaseKey and the user set bGlobalKeyDestroysMe to True,
	// then the vase will destroy (vanish) immediately.
	if ( GetGlobalBool(GlobalVaseKey) && bGlobalKeyDestroysMe )
	{
		GoToState('Broken');
	}
}

defaultproperties
{
    ShardType=Class'M212FlipendoVaseBronzeShard'

	eVulnerableToSpell=SPELL_Flipendo
	
	BreakSound=Sound'HPSounds.hub1_sfx.vase_breaking'
	
	brokentypeMesh=SkeletalMesh'HProps.skFlipendoVaseBronzeBrokenMesh'

    Mesh=SkeletalMesh'HProps.skFlipendoVaseBronzeMesh'
	
	BaseParticles=Class'avifors_hit'
	
	GoodieToSpawn(0)=Class'Jellybean'
	
	Limits=(Max=1,Min=1)
	
	SpawnSpread=(MaxSpread=100.00,MinSpread=75.00)

    StartPos=(X=0.00,Y=0.00,Z=0.00)
	
	bMakeSpawnPersistent=True
	
	bPersistent=False

    AmbientGlow=75
	
	CollisionRadius=15.00

    CollisionHeight=19.00
	
	CollideType=CT_AlignedCylinder
}
