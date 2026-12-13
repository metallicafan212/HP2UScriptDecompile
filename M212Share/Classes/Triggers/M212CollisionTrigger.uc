class M212CollisionTrigger extends Trigger;

enum ESetBool
{
	ignore,
	set_False,
	set_True
};

var(Events) name ActorTag;

var(M212SetCollision) ESetBool bAlignBottom;
var(M212SetCollision) ESetBool bAlignBottomAlways;
var(M212SetCollision) ESetBool bBlockActors;
var(M212SetCollision) ESetBool bBlockCamera;
var(M212SetCollision) ESetBool bBlockPlayers;
var(M212SetCollision) ESetBool bCollideActors;
var(M212SetCollision) ESetBool bCollideWorld;
var(M212SetCollision) ESetBool bDoNotBlockProjectiles;
var(M212SetCollision) ESetBool bProjTarget;

var(M212SetCollisionSize) bool bSetCollisionSize;
var(M212SetCollisionSize) float SetHeight;
var(M212SetCollisionSize) float SetRadius;
var(M212SetCollisionSize) float SetWidth;
var(M212SetCollisionSize) enum ESetCollideType
{
	ignore,
	CT_AlignedCylinder,
	CT_OrientedCylinder,
	CT_Box,
	CT_Shape,
	CT_AlignedOvalCylinder,
	CT_OrientedOvalCylinder,
} SetCollideType;


function Activate(Actor Other, Pawn Instigator)
{
	local Actor A;
	local bool bNBlockActors,bNBlockPlayers,bNCollActors;
	local float NHeight,NRadius,NWidth;
	
	if ( ActorTag != '' )
	{	
		Super.Activate(Other,Instigator);
		
		ForEach AllActors(Class'Actor',A,ActorTag)
		{
			// DivingDeep39: Do SetCollision():
			if ( bBlockActors != ignore || bBlockPlayers != ignore || bCollideActors != ignore )
			{
				if ( bCollideActors == set_True )
				{
					bNCollActors = True;
				}
				else if ( bCollideActors == set_False )
				{
					bNCollActors = False;
				}
				else bNCollActors = A.bCollideActors;
				
				if ( bBlockActors == set_True )
				{
					bNBlockActors = True;
				}
				else if ( bBlockActors == set_False )
				{
					bNBlockActors = False;
				}
				else bNBlockActors = A.bBlockActors;
				
				if ( bBlockPlayers == set_True )
				{
					bNBlockPlayers = True;
				}
				else if ( bBlockPlayers == set_False )
				{
					bNBlockPlayers = False;
				}
				else bNBlockPlayers = A.bBlockPlayers;
					
				A.SetCollision(bNCollActors,bNBlockActors,bNBlockPlayers);
			}
		
			// DivingDeep39: Set other collision vars:
			if ( bBlockCamera != ignore )
			{
				if ( bBlockCamera == set_True )
				{
					A.bBlockCamera = True;
				}
				else if ( bBlockCamera == set_False )
				{
					A.bBlockCamera = False;
				}
			}
			
			if ( bCollideWorld != ignore )
			{
				if ( bCollideWorld == set_True )
				{
					A.bCollideWorld = True;
				}
				else if ( bCollideWorld == set_False )
				{
					A.bCollideWorld = False;
				}
			}
			
			if ( bAlignBottom != ignore )
			{		
				if ( bAlignBottom == set_True )
				{
					A.bAlignBottom = True;
				}
				else if ( bAlignBottom == set_False )
				{
					A.bAlignBottom = False;
				}
			}
			
			if ( bAlignBottomAlways != ignore )
			{
				if ( bAlignBottomAlways == set_True )
				{
					A.bAlignBottomAlways = True;
				}
				else if ( bAlignBottomAlways == set_False )
				{
					A.bAlignBottomAlways = False;
				}
			}
			
			if ( bDoNotBlockProjectiles != ignore )
			{	
				if ( bDoNotBlockProjectiles == set_True )
				{
					A.bDoNotBlockProjectiles = True;
				}
				else if ( bDoNotBlockProjectiles == set_False )
				{
					A.bDoNotBlockProjectiles = False;
				}
			}
			
			if ( bProjTarget != ignore )
			{		
				if ( bProjTarget == set_True )
				{
					A.bProjTarget = True;
				}
				else if ( bProjTarget == set_False )
				{
					A.bProjTarget = False;
				}
			}
			
			// DivingDeep39: Do SetCollisionSize():
			if ( bSetCollisionSize )
			{
				NHeight = SetHeight;
				
				NRadius = SetRadius;
				
				NWidth = SetWidth;
				
				A.SetCollisionSize(NRadius,NHeight,NWidth);
			}
			
			// DivingDeep39: Set CollideType:
			if ( SetCollideType != ignore )
			{
				if ( SetCollideType == CT_AlignedCylinder )
				{
					A.CollideType = CT_AlignedCylinder;
				}
				
				if ( SetCollideType == CT_AlignedOvalCylinder )
				{
					A.CollideType = CT_AlignedOvalCylinder;
				}
				
				if ( SetCollideType == CT_Box )
				{
					A.CollideType = CT_Box;
				}
				
				if ( SetCollideType == CT_OrientedCylinder )
				{
					A.CollideType = CT_OrientedCylinder;
				}
				
				if ( SetCollideType == CT_OrientedOvalCylinder )
				{
					A.CollideType = CT_OrientedOvalCylinder;
				}
				
				if ( SetCollideType == CT_Shape )
				{
					A.CollideType = CT_Shape;
				}
			}
		}
	}
}
