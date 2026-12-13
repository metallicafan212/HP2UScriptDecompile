// ============================================================================
// M212AttachToOwner.
// by DivingDeep39
//
// Attaches/Detaches an actor (Attach actor) to another actor (Owner actor).
//
// Best used for hidden collision-based actors
// like Triggers, CutScenes, or other Bump/Touch events.
//
// Note 1, OwnerActorTag is not required when detaching the actor.
// Note 2, bBlockActors should be False for at least one of the actors.
// Note 3, the Attached actor will not match the Owner's alignment on splines.
// Note 4, actors with a sprite as icon won't attach to the designated bone.
//		Tip: set DrawType to DT_Mesh and insert any Mesh from the Mesh Browser.
// ============================================================================

class M212AttachToOwner extends Trigger;


// Tag of the actor (Attach) you wish to attach/detach.
var() Name	AttachActorTag;

// Tag of the actor (Owner) that receives the Attach actor.
var() Name	OwnerActorTag;

// (Optional) Name of the Owner's bone where the Attach actor has to be attached to.
var() String OwnerBoneName;

// If True, detaches the Attached actor from the Owner actor.
var(M212DetachFromOwner) Bool	bbDetachFromOwner;

// If True, the Detached actor will do a small parable when falling
// (bbDetachFromOwner and bFallOnDetach must be True).
var(M212DetachFromOwner) Bool	bTossOnDetach;

// If True, the Detached actor will fall to the floor
// (bbDetachFromOwner must be True).
var(M212DetachFromOwner) Bool	bFallOnDetach;

// If True, the Detached actor will be destroyed.
// (bbDetachFromOwner must be True).
var(M212DetachFromOwner) Bool	bDestroyOnDetach;

// If True, the Detached actor's Owner var will be cleared
// (bbDetachFromOwner must be True).
var(M212DetachFromOwner) Bool	bSetOwnerToNone;


function Activate(Actor Other, Pawn Instigator)
{
	local Actor	tActor;
	local Actor	tOwner;
	local Actor OldOwner;
	
	// Preliminary check.
	if ( AttachActorTag == '' )
	{
		Log( self $ " can't process. AttachActorTag is empty!" );
		return;
	}
	
	// Another check.
	if ( OwnerActorTag == '' )
	{
		Log( self $ " can't process. OwnerActorTag is empty!" );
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
	
	// Check if the Attach actor exists.
	if ( tActor == None )
	{
		Log( self $ " can't find the AttachActor!" );
		return;
	}
	
	// Check if the Owner actor exists.
	if ( tOwner == None )
	{
		Log( self $ " can't find the OwnerActor!" );
		return;
	}
	
	// If you're attaching the actor...
	if ( !bbDetachFromOwner )
	{		
		if ( tActor.Owner != None )
		{
			OldOwner = tActor.Owner;
		}
		
		tActor.SetOwner(tOwner);
		
		// User should be notified if the Attach actor already had an Owner.
		if ( OldOwner != None )
		{
			Log( self $ ": " $ tActor.Owner $ " replaced " $ OldOwner $ " as Owner of " $ tActor );
		}
		
		// Finally, attach the actor to the Owner.
		tActor.AttachToOwner(Name(OwnerBoneName));
		Log( self $ " attached " $ tActor $ " to Owner " $ tActor.Owner $ " and its Bone " $ OwnerBoneName $ " (AnimBone=" $ tActor.AnimBone $ ")." );
	}
	else
	{
		// ... otherwise, detach the actor from its Owner.
		if ( tActor.Owner != None )
		{
			OldOwner = tActor.Owner;
			
			if ( bFallOnDetach && !bDestroyOnDetach )
			{
				tActor.SetPhysics(PHYS_Falling);
			}
			
			tActor.AnimBone = 0;	// <- detach ourself from any holdingBone
			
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
			
			Log( self $ " detached " $ tActor $ " from old Owner " $ OldOwner );
			
			if ( bDestroyOnDetach )
			{
				tActor.Destroy();
			}
		}
		else
		{
			Log( self $ ": " $ tActor $ " has no Owner to detach from." );
			return;
		}
	}
	
	// Fire the Event, if there is any.
	Super.Activate(Other,Instigator);
}

defaultproperties
{
	bSetOwnerToNone=True
}