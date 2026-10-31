.localvar 0 arguments

:[0]
push.v self.init_window
conv.v.b
bf [5]

:[1]
push.v self.is_border
conv.v.b
bf [3]

:[2]
call.i window_handle(argc=0)
call.i window_get_height(argc=0)
call.i window_get_width(argc=0)
call.i bwindow_init(argc=3)
popz.v
pushi.e 0
pop.v.i self.is_border
b [4]

:[3]
call.i window_handle(argc=0)
call.i bwindow_reset(argc=1)
popz.v
pushi.e 1
pop.v.i self.is_border

:[4]
pushi.e 0
pop.v.i self.init_window

:[5]
pushi.e 27
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [end]

:[6]
call.i game_end(argc=0)
popz.v

:[end]