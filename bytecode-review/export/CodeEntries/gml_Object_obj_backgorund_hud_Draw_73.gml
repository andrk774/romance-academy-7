gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);
for (var X = movement; X < room_width; X += 138)
{
    for (var Y = movement; Y < room_height; Y += 138)
    {
        draw_sprite_ext(spr_background, 0, X, Y, 3, 3, 0, c_white, 1);
    }
}
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_m_hud, 0, 93, 33, 3, 3, 0, c_white, 1);
