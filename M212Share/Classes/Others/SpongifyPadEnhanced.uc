// Metallicafan212:	Provided by MaxG
class SpongifyPadEnhanced based on SpongifyPad;

// Metallicafan212:	TODO! Allow this to be moved and rotated by movers
var() bool 	bRotateWithMover;

var() float TimeEnabled;


state stateEnabled
{
    event BeginState()
    {
		TimeEnabled = 0.0;
    }

    event Tick(float DeltaTime)
    {
        TimeEnabled += DeltaTime;
        UpdateSpecialFX(DeltaTime);

        if (TimeEnabled > fTimeEnabled)
        {
            GotoState('stateGoingToDisabled');
        }
    }
}

// Metallicafan212:	Make the sheet and the particles follow the pad, if we're on a mover
function TurnOnSpecialFX()
{
	local Vector hwd;
	local Vector hwdRotated;

	if ( fxSheet == None )
	{
		fxSheet 					= Spawn(Class'SpongifySheet',self,,Location);
		
		// Metallicafan212:	TODO! This is very broken due to how movers "corral" things attached to it (and harry)
		if(bRotateWithMover)
		{
			// Metallicafan212:	Set the owner and physics
			fxSheet.SetOwner(self);
			fxSheet.SetPhysics(PHYS_Trailer);
		}
		
		fxSheet.DesiredRotation 	= rot(0,0,0);
		fxSheet.DesiredRotation.Yaw += 16383;
		fxSheet.SetRotation(fxSheet.DesiredRotation);
	}
	
	if ( fxSparkles == None )
	{
		if( CollideType == CT_AlignedCylinder || CollideType == CT_OrientedCylinder || CollisionWidth == 0 )
		{
			hwd = Vec(CollisionRadius, CollisionRadius, CollisionHeight);
		} 
		else 
		{
			hwd = Vec(CollisionRadius, CollisionWidth, CollisionHeight);
		}
		
		hwdRotated 						= hwd >> Rotation;
		fxSparkles 						= Spawn(fxSparklesClass,self,,Location);
		fxSparkles.SourceDepth.Base 	= hwdRotated.X * 2.0;
		fxSparkles.SourceWidth.Base 	= hwdRotated.Y * 2.0;
		fxSparkles.SourceHeight.Base 	= hwdRotated.Z * 1.0;
		
		// Metallicafan212:	TODO! This is very broken due to how movers "corral" things attached to it (and harry)
		if(bRotateWithMover)
		{
			// Metallicafan212:	Set the owner and physics
			fxSparkles.SetOwner(self);
			fxSparkles.SetPhysics(PHYS_Trailer);
		}
	}
}



defaultproperties
{
    TimeEnabled=0.0
}