.localvar 0 arguments
.localvar 1 text 360

:[0]
pushi.e 1
pop.v.i global.laught
pushi.e 17
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
pushi.e 17
conv.i.v
push.s "Dialoge"@201
conv.s.v
pushi.e 148
conv.i.v
pushi.e 160
conv.i.v
call.i instance_create_layer(argc=4)
pop.v.v local.text
push.s "divertido"@310
pushloc.v local.text
conv.v.i
pop.v.s [stacktop]self.scr
pushi.e 0
pop.v.i 22.interactive
call.i instance_destroy(argc=0)
popz.v

:[end]