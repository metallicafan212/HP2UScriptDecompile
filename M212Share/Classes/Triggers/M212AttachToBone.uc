// ================================================================================
// M212AttachToBone.
// by DivingDeep39
//
// Attaches/Detaches an actor (Attach actor) to another actor's bone (Owner actor).
// The Attached actor will match the Owner's rotation and
// you can set the Attached actor's (relative) location and rotation.
//
// Best used for cosmetics.
//
// Note 1, the Attached actor's collision will stop working (no Bump/Touch).
// Note 2, OwnerBoneName is not required when detaching the actor.
// ================================================================================

class M212AttachToBone extends Trigger;

// If True and if the OwnerActor is a HPawn,
// the actor will be attached to the Owner's right hand
// just as a wand (no AttachedLocation/Rotation required).
// Will ignore any OwnerBoneName entered.
var() Bool bAttachToHPawnAsWand;

// Tag of the actor (Attach) you wish to attach/detach.
var() Name	AttachActorTag;

// Tag of the actor (OwnerBone) that receives the Attach actor.
var() Name	OwnerActorTag;

// Name of the Owner's bone where the Attach actor has to be attached to.
var() String OwnerBoneName;

// (Optional) Coordinates of the Attached actor's relative location to the Owner's.
var() Vector	AttachLocation;

// (Optional) Angle of the Attached actor's relative rotation to the Owner's.
var() Rotator	AttachRotation;

// If True, detaches the Attached actor from the Owner actor.
var(M212DetachFromBone) Bool	bbDetachFromBone;

// If True, the Detached actor will be destroyed
// (bbDetachFromBone must be True).
var(M212DetachFromBone) Bool	bDestroyOnDetach;

// If True, the Detached actor will do a small parable when falling
// (bbDetachFromBone must be True).
var(M212DetachFromBone) Bool	bTossOnDetach;

// If True, the Detached actor will fall to the floor
// (bbDetachFromBone must be True).
var(M212DetachFromBone) Bool	bFallOnDetach;

// If True, the Detached actor's Owner var will be cleared
// (bbDetachFromBone must be True).
var(M212DetachFromBone) Bool	bSetOwnerToNone;


function Activate(Actor Other, Pawn Instigator)
{
	local Actor	tActor;
	local Actor	tOwner;
	local Actor OldOwner;
	
	// Preliminary check.
	if ( AttachActorTag == '' || OwnerActorTag == '' )
	{
		Log( self $ " can't process. AttachActorTag and OwnerActorTag must be filled!" );
		return;
	}

	// Find the actor to Attach.
	foreach AllActors(Class'Actor',tActor,AttachActorTag)
	{
		break;
	}
	
	// Find the Owner actor.
	foreach AllActors(Class'Actor',tOwner,OwnerActorTag)
	{
		break;
	}
	
	// Check if AttachActor exists.
	if ( tActor == None )
	{
		Log( self $ " can't find the AttachActor!" );
		return;
	}
	
	// Check if OwnerActor exists.
	if ( tOwner == None )
	{
		Log( self $ " can't find the OwnerActor!" );
		return;
	}
	
	// If you're attaching the actor to the Owner's bone...
	if ( !bbDetachFromBone )
	{				
		if ( bAttachToHPawnAsWand )
		{
			if ( tOwner.IsA('HPawn') )
			{
				tActor.SetCollision(False,False,False);
				HPawn(tOwner).AttachActorToWeaponBone(tActor);
			}
			else
			{
				Log( self $ " can't attach actor as Wand because Owner " $ tOwner $ " is not a HPawn!" );
				return;
			}
		}
		else
		{
			if ( OwnerBoneName != "" )
			{
				if ( tActor.Owner != None )
				{
					OldOwner = tActor.Owner;
				}
				
				tOwner.AttachToBone(tActor,Name(OwnerBoneName));
				
				// User should be notified if the Attach actor already had an Owner.
				if ( OldOwner != None )
				{
					Log( self $ ": " $ tActor.Owner $ " replaced " $ OldOwner $ " as Owner of " $ tActor );
				}
			}
			else
			{
				Log( self $ " can't process. OwnerBoneName is empty!" );
				return;
			}
		}
		
		tActor.RelativeLocation = AttachLocation;
		tActor.RelativeRotation = AttachRotation;
		
		Log( self $ " attached " $ tActor $ " to Owner " $ tOwner $ " and its Bone " $ tActor.AttachmentBone );
	}
	else
	{
		// ... otherwise, detach the actor from its Owner's bone.
		if ( tActor.AttachmentBone != '' && tActor.Owner == tOwner || HPawn(tOwner).ActorToLinkToWeapBone != None )
		{			
			if ( HPawn(tOwner).ActorToLinkToWeapBone == tActor )
			{
				HPawn(tOwner).UnAttachActorFromWeaponBone();
				
				if ( bFallOnDetach && !bDestroyOnDetach )
				{
					tActor.SetPhysics(PHYS_Falling);
				}
			}
			else
			{
				tOwner.DetachFromBone(tActor);
			}
			
			if ( !bFallOnDetach && !bDestroyOnDetach )
			{
				tActor.SetPhysics(PHYS_Trailer);
			}
			
			// Toss it away
			if ( bTossOnDetach && !bDestroyOnDetach )
			{
				if( tActor == tOwner )
				{
					Pawn(tActor).StopMoving();
				}	
				else
				{
					tActor.Velocity = (normal((tActor.Location - tOwner.Location) * vect(1,1,0)) + vect(0,0,1.5)) * 75;
				}
			}
			
			if ( bSetOwnerToNone )
			{
				tActor.SetOwner(None);
			}
			
			Log( self $ " detached " $ tActor $ " from old Owner " $ tOwner $ " and its Bone." );
			
			if ( bDestroyOnDetach )
			{
				tActor.Destroy();
			}
		}
		else
		{
			Log( self $ ": " $ tActor $ " has no Bone to detach from." );
			return;
		}
	}
	
	// Fire the Event, if there is any.
	Super.Activate(Other,Instigator);
}

defaultproperties
{
	bFallOnDetach=True
	
	bSetOwnerToNone=True
}