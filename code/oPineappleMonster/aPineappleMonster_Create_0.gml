/// IMPORT

CurrentPhase = "NotSpawned";
BaseSpawnDelay = 5;
SpawnDelay = BaseSpawnDelay;
CamOrder = array_shuffle([1, 2, 3, 4, 5, 6, 7, 8]);
CamNum = 0;
CurrentCam = CamOrder[0];
FlashedFrames = 0;
ShakeValue = 0;
FlashedTime = -1;
SPRITE_CamerasIdle = skin_sprite(#s("PineappleCamIdle"), ID, "sprite_01.png");
SPRITE_CamerasFlashedBody = skin_sprite(#s("PineappleCamFlashed_body"), ID, "sprite_02.png");
SPRITE_CamerasFlashedHand = skin_sprite(#s("PineappleCamFlashed_hand"), ID, "sprite_03.png");
SPRITE_CamerasFlashedHead = skin_sprite(#s("PineappleCamFlashed_head"), ID, "sprite_04.png");
SPRITE_CamRadar = skin_sprite(#s("CamRadarIcon_Pineapple"), ID, "camradar.png");
SOUND_Flashed = skin_sound(#sfx("PineappleFlashed"), ID, "sq_flashed");
