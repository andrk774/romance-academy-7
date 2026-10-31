.localvar 0 arguments
.localvar 1 text 69

:[0]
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
push.s "intenta"@203
pushloc.v local.text
conv.v.i
pop.v.s [stacktop]self.scr
pushi.e 0
pop.v.i 22.interactive
pushi.e 10
conv.i.v
pushi.e 25
conv.i.v
pushi.e 0
conv.i.v
call.i scr_points(argc=3)
popz.v

:[end]