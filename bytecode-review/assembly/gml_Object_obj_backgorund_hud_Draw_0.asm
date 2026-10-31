.localvar 0 arguments

:[0]
pushi.e 0
conv.i.v
call.i gpu_set_blendenable(argc=1)
popz.v
pushi.e 1
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
call.i gpu_set_colorwriteenable(argc=4)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_alpha(argc=1)
popz.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
pushi.e 3
conv.i.v
pushi.e 33
conv.i.v
pushi.e 93
conv.i.v
pushi.e 1
conv.i.v
pushi.e 28
conv.i.v
call.i draw_sprite_ext(argc=9)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_alpha(argc=1)
popz.v
pushi.e 1
conv.i.v
pushi.e 1
conv.i.v
pushi.e 1
conv.i.v
pushi.e 1
conv.i.v
call.i gpu_set_colorwriteenable(argc=4)
popz.v
pushi.e 1
conv.i.v
call.i gpu_set_blendenable(argc=1)
popz.v

:[end]