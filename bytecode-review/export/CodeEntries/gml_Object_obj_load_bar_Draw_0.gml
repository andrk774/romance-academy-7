color1 = make_color_rgb(79, 32, 38);
color2 = make_color_rgb(96, 231, 242);
draw_set_color(color1);
draw_rectangle(x + 4, y + 3, (x + sprite_width) - 4, (y + sprite_height) - 3, false);
draw_set_color(color2);
draw_rectangle(x + 4, y + 3, (x + load_charge) - 4, (y + sprite_height) - 3, false);
draw_self();
