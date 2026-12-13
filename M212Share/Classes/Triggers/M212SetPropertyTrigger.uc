class M212SetPropertyTrigger extends Trigger;
// by DivingDeep39

var() name	 ActorTag;	// Enter the tag of the actor whose properties you want to change. Only one actor tag can be entered.
var() string PropertyAndValue;	// Enter the name of the actor's property you want to change, "=", and the value you want the property to receive. Enter a space and repeat for other properties.

// Example:
//
// ActorTag:GNOME
// PropertyAndValue:bAlignBottom=False GroundRunSpeed=310 RotationRate=(Pitch=100000,Yaw=15000,Roll=10000) fFlipPushForceZ=500 Velocity=(x=300000,y=-20000,z=0) eVulnerableToSpell=SPELL_Skurge
//
// Note: you can set either one property or as many as you like. Remember to put spaces only to separate a Property=Value from the other. Not all properties can be set this way.

function Activate(Actor Other, Pawn Instigator)
{
	local Actor		tActor;
	local string	Parsed;
	local string 	Prop;
	local string 	Val;
	local int		i;
	
	
	if ( ActorTag == '' || PropertyAndValue == "" )
	{
		Log(self $" couldn't process. Missing ActorTag and/or PropertyAndValue.");
		return;
	}
	
	Super.Activate(Other,Instigator);
		
	foreach AllActors(Class'Actor',tActor,ActorTag)
	{
		i = 1;
		
		Parsed = ParseDelimitedString(PropertyAndValue, " ", i, false);
			
		while(Len(Parsed) != 0)
		{
			Prop 	= ParseDelimitedString(Parsed, "=", 1, false);
				
			Val 	= Right(Parsed, len(Parsed) - len(Prop) - 1);

			tActor.SetPropertyText(Prop, Val);
			
			if(Caps(tActor.GetPropertyText(Prop)) != Caps(Val))
			{
				Log(self $": Unreconized property (or unsettable) " $ Prop $ "=" $ Val $" in Actor "$ tActor);
			}
			else
			{
				Log(self$": Set " $ Prop $ " to " $ Val $" in Actor "$ tActor);
			}
				
			Parsed = ParseDelimitedString(PropertyAndValue, " ", ++i, false);
		}
	}
}

