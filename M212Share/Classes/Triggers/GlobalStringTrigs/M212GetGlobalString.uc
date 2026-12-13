// Metallicafan212:	This trigger is a little more complex. It will grab the global string and use it, if it matches the configured value.
//					There are multiple modes of operation: 
//					on PreBeginPlay: 	which will do the action on preBeginPlay (with an optional timer)
//					on Trigger:			which will read the string, but will wait until we're triggered to do anything (with an optional timer)
class M212GetGlobalString based on trigger;

enum eGlobalMode
{
	GM_PreBeginPlay,
	GM_OnTrigger
};

var() eGlobalMode 	OperationMode;
var() string		Key;
var() string		Value;

// Metallicafan212:	How long to wait to trigger our event
var() float			Delay;

// Metallicafan212:	If to retrigger on a loop
var() bool			bRetriggerEndlessly;

// Metallicafan212:	If to force capitalization
var() bool			bCapitalize;

// Metallicafan212:	Internal vars
var   bool			bKeyMatches;

event PreBeginPlay()
{
	local string K;
	local string V;
	local string Got;
	
	Super.PreBeginPlay();
	
	if(OperationMode == GM_PreBeginPlay)
	{
		K = Key;
		V = Value;
		
		if(bCapitalize)
		{
			K = Caps(Key);
			V = Caps(Value);
		}
		
		log(self $ ": Checking global string key " $ K);
		
		Got = GetGlobalString(K);
		
		if(Got != "")
		{
			if(bCapitalize)
				Got = Caps(Got);
				
			// Metallicafan212:	We got our value!
			if(Got == V)
			{
				bKeyMatches = true;
				log(self $ ": key matches! Global: " $ Got $ ", checked: " $ V);
			}
			else
			{
				log(self $ ": key doesn't match! Global: " $ Got $ ", checked: " $ V);
			}
		}
		else
		{
			log("Got null string from db");
		}
		
		if(bKeyMatches)
		{
			if(Delay <= 0.0)
			{	
				// Metallicafan212:	Do it now
				Timer();
			}
			else
			{
				SetTimer(Delay, bRetriggerEndlessly);
			}
		}
	}
}

function Timer()
{
	// Metallicafan212:	Trigger the event we have
	log("Triggering event " $ Event);
	TriggerEvent(Event, self, Level.PlayerHarryActor);
}

function Activate( actor Other, pawn Instigator )
{	
	local String k;
	local String v;
	local String Got;

	// Metallicafan212:	Not needed, was copied from my trigger template
	//Super.Activate(Other, Instigator);
	
	// Metallicafan212:	Only do this if we are in the right mode, and we found our key
	//					Search for it on activate though, as it might've been set in play
	if(OperationMode == GM_OnTrigger)
	{
		k = Key;
		v = Value;
		
		if(bCapitalize)
		{
			k = Caps(k);
			v = Caps(v);
		}
		
		Got = GetGlobalString(K);
		
		if(Got != "")
		{
			if(bCapitalize)
				Got = Caps(Got);
				
			// Metallicafan212:	We got our value!
			if(Got == K)
			{
				bKeyMatches = true;
				log(self $ ": key matches! Global: " $ Got $ ", checked: " $ K);
			}
			else
			{
				log(self $ ": key doesn't match! Global: " $ Got $ ", checked: " $ K);
			}
		}
		
		if(bKeyMatches)
		{
			if(Delay <= 0.0)
			{	
				// Metallicafan212:	Do it now
				Timer();
			}
			else
			{
				SetTimer(Delay, bRetriggerEndlessly);
			}
		}
	}
}

DefaultProperties
{
	OperationMode=GM_PreBeginPlay
	Key="M212"
	Value="Is Based"
}