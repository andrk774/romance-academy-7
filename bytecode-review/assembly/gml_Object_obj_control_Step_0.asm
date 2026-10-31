.localvar 0 arguments

:[0]
pushi.e 13
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [5]

:[1]
push.v self.is_border
conv.v.b
bf [3]

:[2]
call.i window_handle(argc=0)
call.i bwindow_in_front(argc=1)
popz.v
b [4]

:[3]
call.i window_handle(argc=0)
call.i bwindow_not_front(argc=1)
popz.v

:[4]
pushi.e 1
pop.v.i self.init_window

:[5]
push.v self.is_border
conv.v.b
not.b
bf [7]

:[6]
call.i os_is_paused(argc=0)
conv.v.b
b [8]

:[7]
push.e 0

:[8]
bf [end]

:[9]
call.i window_handle(argc=0)
call.i bwindow_not_front(argc=1)
popz.v

:[end]