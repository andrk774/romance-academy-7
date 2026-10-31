.localvar 0 arguments

:[0]
pushi.e 24
conv.i.v
push.s "Cat"@244
conv.s.v
pushi.e -128
conv.i.v
pushi.e 480
conv.i.v
call.i instance_create_layer(argc=4)
popz.v
pushbltn.v self.argument0
conv.v.i
dup.i 0
push.i 0
cmp.i.i LTE
bt [2]

:[1]
pushi.e 25
conv.i.v
push.s "Cat"@244
conv.s.v
pushi.e -200
conv.i.v
pushi.e -128
conv.i.v
call.i random_range(argc=2)
pushi.e 900
conv.i.v
pushi.e 100
conv.i.v
call.i random_range(argc=2)
call.i instance_create_layer(argc=4)
popz.v
pushi.e 25
conv.i.v
push.s "Cat"@244
conv.s.v
pushi.e -200
conv.i.v
pushi.e -128
conv.i.v
call.i random_range(argc=2)
pushi.e 900
conv.i.v
pushi.e 100
conv.i.v
call.i random_range(argc=2)
call.i instance_create_layer(argc=4)
popz.v
pushi.e 25
conv.i.v
push.s "Cat"@244
conv.s.v
pushi.e -200
conv.i.v
pushi.e -128
conv.i.v
call.i random_range(argc=2)
pushi.e 900
conv.i.v
pushi.e 100
conv.i.v
call.i random_range(argc=2)
call.i instance_create_layer(argc=4)
popz.v
push.i 1
sub.i.i
dup.i 0
conv.i.b
bt [1]

:[2]
popz.i

:[end]