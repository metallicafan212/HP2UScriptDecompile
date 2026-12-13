// Metallicafan212:	This timer implements HP2 Speedrun rules as of 2023-12-03
class SpeedrunTimer based on CountUpTimer;

event LevelChange(String OldLevelName, String NewLevelName)
{
	// Metallicafan212:	Start timing on the first PrivetDr load
	if(bPause && InStr(Caps(OldLevelName), "PRIVETDR") != -1 && InStr(Caps(NewLevelName), "PRIVETDR") != -1)
	{
		// Metallicafan212:	Unpause the timer
		bPause = false;
	}
}

event LoadGame(bool bInitialSlot, int Slot)
{
	// Metallicafan212:	Assume that we're loading a segment, and therefore should unpause the timer
	if(bPause)
		bPause = false;
}

// Metallicafan212:	To be hardware-agnostic, disregard savegame time
event bool ShouldPauseOnSaveGame()
{
	return true;
}

// Metallicafan212:	If a failed load adds back on the time taken to the timer
event bool ShouldTimeFailedLoads()
{
	return false;
}

DefaultProperties
{
	// Metallicafan212: Timer starts paused
	bPause=true
}