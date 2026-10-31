gpu_set_blendenable(false);
gpu_set_colorwriteenable(0, 0, 0, 1);
draw_set_alpha(0);
draw_sprite_ext(spr_m_hud, 1, 93, 33, 3, 3, 0, c_black, 0);
draw_set_alpha(1);
gpu_set_colorwriteenable(1, 1, 1, 1);
gpu_set_blendenable(true);
