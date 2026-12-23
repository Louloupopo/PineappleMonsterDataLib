/// IMPORT

if (!(CurrentPhase == "InCams" || CurrentPhase == "Flashed"))
{
    exit;
}

draw_on_cam(CurrentCam, function()
{
    if (CurrentPhase == "InCams")
    {
        draw_sprite(SPRITE_CamerasIdle, 0, 0, 0);
    }
    else if (CurrentPhase == "Flashed")
    {
        draw_sprite(SPRITE_CamerasFlashedBody, 0, 0, 0);
        draw_sprite(SPRITE_CamerasFlashedHand, 0, 0 + (random_range(-1, 0) * ShakeValue), 0 + (random(1) * ShakeValue));
        draw_sprite(SPRITE_CamerasFlashedHead, 0, 0 + (random_range(-1, 1) * ShakeValue * 2), 0 + (random_range(-1, 1) * ShakeValue * 2));
        
        if ((global.RunTime - FlashedTime) <= 0.075)
        {
            draw_rectangle_color(0, 0, 400, 300, c_white, c_white, c_white, c_white, false);
        }
    }
});

