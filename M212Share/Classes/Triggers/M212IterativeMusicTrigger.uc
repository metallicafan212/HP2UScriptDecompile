// Metallicafan212:	Trigger to showcase the iterative music system 
// 					Will contain more options later, but for now it triggers a music track, and future call of trigger will iterate it
class M212IterativeMusicTrigger based on Trigger;

var() 	bool 	bFadeOutOthers;
var()	bool	bPlayOnceOnly;
var() 	float	FadeOut;
var() 	float	FadeIn;
var() 	float	InitialTimestamp;
var() 	String	MusicFile;
var() 	int		StartingLoopNum;

// Metallicafan212:	We have to hold onto the handle
var  	int		MusicHandle;


function Activate( actor Other, pawn Instigator )
{	
	// Metallicafan212:	If we have an event, trigger the others
	super.Activate(Other, Instigator);
	
	// Metallicafan212:	Check if we've played already
	if(MusicHandle != 0)
	{
		// Metallicafan212:	Iterate
		IterateMusicSampleLoop(MusicHandle);
	}
	else
	{
		// Metallicafan212:	Check if we need to fade out others
		if(bFadeOutOthers)
		{
			StopAllMusic(FadeOut);
		}
		
		// Metallicafan212:	Now play the music
		if(MusicFile != "")
		{
			MusicHandle = PlayMusic(MusicFile, FadeIn, InitialTimestamp, bPlayOnceOnly );
		}
	}
}
