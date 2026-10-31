if (salud > 50)
{
    life_color = 16777215;
}
else if (salud > 25)
{
    life_color = 4235519;
}
else
{
    life_color = 255;
}
h_x1 = (860 - (string_width(love_points) / 2) - (sprite_get_width(spr_hearth_s) * 3)) + 8;
h_x2 = (860 + (string_width(love_points) / 2) + (sprite_get_width(spr_hearth_s) * 3)) - 12;
draw_set_color(c_purple);
draw_set_font(fnt_hud_1);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text_ext(860, 57, PT, 25, 129);
draw_set_valign(fa_middle);
draw_text_ext(860, 122, love_points, 20, 129);
draw_set_font(fnt_hud_2);
draw_text(860, 181, CA);
draw_text(pos_carisma + 1, pos_carisma_y, global.carisma);
draw_text(860, 246, SA);
draw_text(pos_salud + 1, pos_salud_y, string(salud) + "%");
draw_text(860, 310, VI);
draw_text(860, 327, global.vidas);
draw_text(860, 375, DA);
draw_text(pos_damage + 1, pos_damage_y, string(damage) + "%");
draw_text(860, 438, PU);
draw_text(pos_p_ups + 1, pos_p_ups_y, global.power_ups);
draw_set_halign(fa_left);
draw_set_font(fnt_hud_1);
draw_text(802, 511, DI + " " + string(global.day));
draw_text(802, 544, HO + " " + string(global.hour));
draw_set_color(c_white);
draw_set_font(fnt_hud_1);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text_ext(858, 57, PT, 25, 129);
draw_set_valign(fa_middle);
draw_text_ext(858, 122, love_points, 20, 129);
draw_set_font(fnt_hud_2);
draw_text(858, 181, CA);
draw_text(pos_carisma - 1, pos_carisma_y, global.carisma);
draw_text(858, 246, SA);
draw_set_color(life_color);
draw_text(pos_salud - 1, pos_salud_y, string(salud) + "%");
draw_set_color(c_white);
draw_text(858, 310, VI);
draw_text(858, 327, global.vidas);
draw_text(858, 375, DA);
draw_text(pos_damage - 1, pos_damage_y, string(damage) + "%");
draw_text(858, 438, PU);
draw_text(pos_p_ups - 1, pos_p_ups_y, global.power_ups);
draw_set_halign(fa_left);
draw_set_font(fnt_hud_1);
draw_text(800, 511, DI + " " + string(global.day));
draw_text(800, 544, HO + " " + string(global.hour));
