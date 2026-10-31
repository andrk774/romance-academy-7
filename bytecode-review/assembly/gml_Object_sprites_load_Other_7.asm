.localvar 0 arguments

:[0]
push.v self.sprite
push.v self.sprites_total
cmp.v.v LT
bf [2]

:[1]
push.v self.sprite
push.e 1
add.i.v
pop.v.v self.sprite
pushi.e 0
pop.v.i self.image_index
b [end]

:[2]
pushi.e 1
pop.v.i 5.Load
pushi.e 1
conv.i.v
call.i instance_destroy(argc=1)
popz.v
pushi.e 2
conv.i.v
call.i instance_destroy(argc=1)
popz.v
call.i instance_destroy(argc=0)
popz.v

:[end]