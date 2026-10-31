.localvar 0 arguments

:[0]
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [2]

:[1]
push.d 2.1
pop.v.d self.image_xscale
push.d 1.6
pop.v.d self.image_yscale
b [end]

:[2]
pushi.e 2
pop.v.i self.image_xscale
push.d 1.5
pop.v.d self.image_yscale

:[end]