// Metallicafan212:	Spongify pad that sets the sheet and particles to PHYS_Trailer so it can move
class M212SpongifyPad based on SpongifyPad;

var() bool bMovableSheet;

function TurnOnSpecialFX()
{
	local Vector hwd;
	local Vector hwdRotated;

	if ( fxSheet == None )
	{
		fxSheet = Spawn(Class'SpongifySheet',self,,Location);
		fxSheet.DesiredRotation = rot(0,0,0);
		fxSheet.DesiredRotation.Yaw += 16383;
		fxSheet.SetRotation(fxSheet.DesiredRotation);
		
		// Metallicafan212:	Set the owner and physics
		//					TODO!
		if(bMovableSheet)
		{
			fxSheet.SetOwner(self);
			fxSheet.SetPhysics(PHYS_Trailer);
		}
	}
	if ( fxSparkles == None )
	{
		if( CollideType == CT_AlignedCylinder || CollideType == CT_OrientedCylinder || CollisionWidth == 0 )
		{
			hwd = Vec(CollisionRadius,CollisionRadius,CollisionHeight);
		} 
		else 
		{
			hwd = Vec(CollisionRadius,CollisionWidth,CollisionHeight);
		}
		hwdRotated = hwd >> Rotation;
		fxSparkles = Spawn(fxSparklesClass,self,,Location);
		fxSparkles.SourceDepth.Base = hwdRotated.X * 2.0;
		fxSparkles.SourceWidth.Base = hwdRotated.Y * 2.0;
		fxSparkles.SourceHeight.Base = hwdRotated.Z * 1.0;
		
		// Metallicafan212:	Set the owner and physics
		//					TODO!
		if(bMovableSheet)
		{
			fxSparkles.SetOwner(self);
			fxSparkles.SetPhysics(PHYS_Trailer);
		}
	}
}