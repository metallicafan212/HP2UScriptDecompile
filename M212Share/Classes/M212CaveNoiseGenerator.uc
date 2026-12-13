// Metallicafan212:	Generate a random MC cave noise every 30-120 secs
class M212CaveNoiseGenerator based on Actor;

var() 	Array<Sound>	CaveNoises;
var		float			NextSound;
var 	int				LastSound;

// Metallicafan212:	Option to force 3d
var()	bool			bPlay3D;

// Metallicafan212:	Options for min and max time between sounds
var() 	float			MinWaitTime;
var() 	float			MaxWaitTime;

event PostBeginPlay()
{
	super.PostBeginPlay();
	
	// Metallicafan212:	Set the next sound
	LastSound = -1;
	
	// Metallicafan212:	Rand it
	NextSound = randRange(MinWaitTime, MaxWaitTime);
	
}

event Tick(float DeltaTime)
{
	local int i;
	super.Tick(DeltaTime);
	
	if(CaveNoises.Length <= 1)
		return;
	
	// Metallicafan212:	Decrement the counter
	NextSound -= DeltaTime;
	
	if(NextSound <= 0.0)
	{
		// Metallicafan212:	Get a new sound
		i = rand(CaveNoises.Length);
		
		while(i == LastSound)
		{
			i = rand(CaveNoises.Length);
		}
		
		// Metallicafan212:	Play the next one
		PlaySound(CaveNoises[i], SLOT_Interact, 1.0, false, 5000, 1.0, !bPlay3D, false);
		LastSound = i;
		
		// Metallicafan212:	Set a new wait
		NextSound = randRange(MinWaitTime, MaxWaitTime);
	}
}

DefaultProperties
{
	bHidden=True
	// Metallicafan212:	Used in the cursed mod, can't include the sounds lmao
	//CaveNoises(0)=Sound'Minecraft.AmbientCave.Cave1'
	//CaveNoises(1)=Sound'Minecraft.AmbientCave.Cave2'
	//CaveNoises(2)=Sound'Minecraft.AmbientCave.Cave3'
	//CaveNoises(3)=Sound'Minecraft.AmbientCave.Cave4'
	//CaveNoises(4)=Sound'Minecraft.AmbientCave.Cave5'
	//CaveNoises(5)=Sound'Minecraft.AmbientCave.Cave6'
	//CaveNoises(6)=Sound'Minecraft.AmbientCave.Cave7'
	//CaveNoises(7)=Sound'Minecraft.AmbientCave.Cave8'
	//CaveNoises(8)=Sound'Minecraft.AmbientCave.Cave9'
	//CaveNoises(9)=Sound'Minecraft.AmbientCave.Cave10'
	//CaveNoises(10)=Sound'Minecraft.AmbientCave.Cave11'
	//CaveNoises(11)=Sound'Minecraft.AmbientCave.Cave13'
	
	MinWaitTime=30
	MaxWaitTime=120
}