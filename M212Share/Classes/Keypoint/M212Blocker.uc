//================================================================================
// M212Blocker.
// by Metallicafan212 (after DivingDeep39 messed up)
//
// A blocker that allows you to toggle everything via external trigger.
//================================================================================

class M212Blocker extends Keypoint;

var() bool bToggleBlockActors;
var() bool bToggleBlockCamera;
var() bool bToggleBlockPlayers;
var() bool bToggleCollideActors;


function Trigger (Actor Other, Pawn EventInstigator)
{
    local bool bNewCollAct, bNewBlockAct, bNewBlockPlay;
    
    // Metallicafan212:	Save the current state
    bNewCollAct		= bCollideActors;
    bNewBlockAct 	= bBlockActors;
    bNewBlockPlay 	= bBlockPlayers;
    
    // Metallicafan212:	Optionally flip the bools if requested
    if ( bToggleBlockActors )
    {
        bNewBlockAct = !bNewBlockAct;
    }
    
    if ( bToggleBlockCamera )
    {
        bBlockCamera = !bBlockCamera;
    }
    
    if ( bToggleBlockPlayers )
    {
        bNewBlockPlay = !bNewBlockPlay;
    }
    
    if ( bToggleCollideActors )
    {
        bNewCollAct = !bNewCollAct;
    }
    
    // Metallicafan212:	Set the collision once to remove collision thrashing (hashing collision is NOT a quick process, we want to do as little of this as possible)
    SetCollision(bNewCollAct, bNewBlockAct, bNewBlockPlay);
}