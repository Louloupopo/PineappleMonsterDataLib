/// IMPORT

AI = global.AILevels[ID];

if (AI == 0)
{
    exit;
}

if (CurrentPhase == "Reset")
{
    CurrentPhase = "NotSpawned";
    SpawnDelay = BaseSpawnDelay;
}

if (CurrentPhase == "NotSpawned")
{
    if (SpawnDelay <= 0)
    {
        CurrentPhase = "InCams";
        CamNum = (CamNum + 1) % array_length(CamOrder);
        CurrentCam = CamOrder[CamNum];
        fuzz_up(CurrentCam);
        global.output("Entered Cam " + string(CurrentCam));
    }
    else
    {
        SpawnDelay -= 0.016666666666666666;
    }
}

if (CurrentPhase == "InCams")
{
    var Watched = global.CamUp && global.MonitorSystem == "Cameras" && global.Cam == CurrentCam;
    
    if (Watched && global.Flashlight)
    {
        CurrentPhase = "Flashed";
        FlashedTime = global.RunTime;
        global.output("Flashed");
        FlashedFrames = 0;
        ShakeValue = 70;
        audio_play_sound(SOUND_Flashed, 20, false);
    }
}

if (CurrentPhase == "Flashed")
{
    if (FlashedFrames >= 30)
    {
        fuzz_up(CurrentCam);
        CurrentPhase = "Reset";
        global.output("Reset");
    }
    else
    {
        FlashedFrames++;
        ShakeValue = max(ShakeValue - 4, 0);
    }
}

depth = 4;

