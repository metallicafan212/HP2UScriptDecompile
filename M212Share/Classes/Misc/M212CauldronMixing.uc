//================================================================================
// M212CauldronMixing.
// by DivingDeep39 & Omega
//
// Can be activated in any Game State and provides optional fixes.
//================================================================================

class M212CauldronMixing extends CauldronMixing;

//DD39: If True, it prevents any actor other than Harry from triggering the cauldron
var(CauldronMixing) bool bOnlyHarryCanMix;

//DD39: If True, it fixes the infinite potions bug when the HUD clips out of bounds and the ingredient actors can't find the spawn location
var(CauldronMixing) bool bFixInfinitePotionsBug;

//DD39: If True, it checks if GState >= iGamestateEnabledOn
var (CauldronMixing) bool bCheckForGState;

event Bump (Actor Other)
{
	if (bOnlyHarryCanMix)
	{
		if (Other != PlayerHarry)
		{
			return;
		}
	}
	
	// Metallicafan212:	Automatically check if we're allowed to mix.
	if(bAutoTestGameState && !bMixingEnabled)
	{
		if(PlayerHarry.iGameState >= iGamestateEnabledOn)
		{
			bMixingEnabled = true;
		}
	}
	
	//DD39: If bCheckForGState is True, then check for the correct GState before brewing.
	//		If the current GState is lower than the value set in iGamestateEnabledOn, it won't brew.
	//		If bCheckForGState is False, brew as normal.
	if ( bCheckForGState )
	{
		if ( PlayerHarry.iGameState < iGamestateEnabledOn )
		{
			GotoState('CauldronsNotAvailableYet');
		} 
		else 
		{
			if ( bMixingEnabled && StartMixOn == StartMixOn_Bump && HaveWiggenPotionIngredients() )
			{
				TriggerEvent(Event,None,None);
				GotoState('Mixing');
			}
		}
	} 
	else 
	{
		if ( bMixingEnabled && StartMixOn == StartMixOn_Bump && HaveWiggenPotionIngredients() )
		{
			TriggerEvent(Event,None,None);
			GotoState('Mixing');
		}
	}
}

state Mixing
{
	ignores Bump;
	begin:
		PlayerHarry.DoPotionMixingBegin();
		sgPotionIngr.SetEffectTypeToPermanent();
		sgPotions.SetEffectTypeToPermanent();
		sgPotionIngr.SetCutSceneRenderMode(True);
		sgPotions.SetCutSceneRenderMode(True);
		Sleep(0.5);
		vTopOfCauldron = Location;
		vTopOfCauldron.Z += 40;
		nPotionCount = GetNumPotionsToMake();

		for(i = 0; i < nPotionCount; i++)
		{
			vFlobberHudLoc = sgPotionIngr.GetItemLocation(Class'StatusItemFlobberMucus',False);
			propTemp = HProp(FancySpawn(Class'FlobberwormMucus',,,vFlobberHudLoc));
			
			//DD39: If the HUD's position is oob and mucus can't fit in the location
			if (PropTemp == None)
			{
				if (bFixInfinitePotionsBug)
				{
					MucusFromHarryToHUD();
				}
			}
	   
			propTemp.fMinFlyToHudScale = 0.1;
			propTemp.fMaxFlyToHudScale = 0.4;
			propTemp.DoDropOffProp(vTopOfCauldron,True);
			Sleep(0.1);
			
			vWiggenHudLoc = sgPotionIngr.GetItemLocation(Class'StatusItemWiggenBark',False);
			propTemp = HProp(FancySpawn(Class'WiggentreeBark',,,vFlobberHudLoc));
		
			//DD39: If the HUD's position is oob and bark can't fit in the location
			if (PropTemp == None)
			{
				if (bFixInfinitePotionsBug)
				{
					BarkFromHarryToHud();
				}
			}
		
			propTemp.fMinFlyToHudScale = 0.1;
			propTemp.fMaxFlyToHudScale = 0.4;
			propTemp.DoDropOffProp(vTopOfCauldron,True);
			Sleep(0.1);
		}
	  
		PlayerHarry.DoPotionMixingStir();
		Sleep(1.0);

		for(i = 0; i < nPotionCount; i++)
		{
			vWWellPotionHudLoc = sgPotions.GetItemLocation(Class'StatusItemWiggenwell',False);
			propTemp = HProp(FancySpawn(Class'WWellCauldronBottle',,,vTopOfCauldron));
			Sleep(0.25);
			propTemp.fTotalFlyTime = 0.5;
			propTemp.fMinFlyToHudScale = 0.8;
			propTemp.DoPickupProp();
			Sleep(0.25);
		}
	  
		SetCauldronFX(CauldronFX_Mixed);
		Sleep(0.3);
		
		PlayerHarry.DoPotionMixingIdle();
		PlaySound(Sound'Potion_complete');
		PlayerHarry.DoPotionMixingEnd();
		Sleep(4.5);
	  
		sgPotionIngr.SetCutSceneRenderModeToNormal();
		sgPotions.SetCutSceneRenderModeToNormal();
		sgPotionIngr.SetEffectTypeToNormal();
		sgPotions.SetEffectTypeToNormal();
		GotoState('Idle');
}

//DD39: Mucus is spawned in Harry and then moved to the HUD
function MucusFromHarryToHUD()
{
	propTemp = HProp(FancySpawn(Class'FlobberwormMucus',,,PlayerHarry.Location));
	propTemp.SetLocation(vFlobberHudLoc);
}

//DD39: Bark is spawned in Harry and then moved to the HUD
function BarkFromHarryToHud()
{
	propTemp = HProp(FancySpawn(Class'WiggentreeBark',,,PlayerHarry.Location));
	propTemp.SetLocation(vFlobberHudLoc);
}

defaultproperties
{
}