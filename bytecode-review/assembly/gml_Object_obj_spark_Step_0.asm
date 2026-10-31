.localvar 0 arguments

:[0]
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [3]

:[1]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [3]

:[2]
push.v self.image_alpha
pushi.e 1
cmp.i.v EQ
b [4]

:[3]
push.e 0

:[4]
bf [6]

:[5]
pushi.e 0
pop.v.i self.alpha
pushi.e 0
conv.i.v
pushi.e 100
conv.i.v
pushi.e 25
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[6]
push.v self.alpha
pushi.e 0
cmp.i.v EQ
bf [8]

:[7]
push.v self.image_alpha
pushi.e 0
cmp.i.v EQ
b [9]

:[8]
push.e 0

:[9]
bf [11]

:[10]
pushi.e 4
conv.i.v
pushi.e 1
conv.i.v
call.i random_range(argc=2)
pop.v.v self.image_xscale
push.v self.image_xscale
pop.v.v self.image_yscale
pushi.e 950
conv.i.v
pushi.e 25
conv.i.v
call.i irandom_range(argc=2)
pop.v.v self.x
pushi.e 580
conv.i.v
pushi.e 400
conv.i.v
call.i irandom_range(argc=2)
pushi.e 200
conv.i.v
pushi.e 20
conv.i.v
call.i irandom_range(argc=2)
call.i choose(argc=2)
pop.v.v self.y
pushi.e 1
pop.v.i self.alpha

:[11]
push.v self.alpha
pushi.e 1
cmp.i.v EQ
bf [13]

:[12]
push.v self.image_alpha
pushi.e 1
cmp.i.v LT
b [14]

:[13]
push.e 0

:[14]
bf [16]

:[15]
push.v self.image_alpha
push.d 0.05
add.d.v
pop.v.v self.image_alpha

:[16]
push.v self.alpha
pushi.e 0
cmp.i.v EQ
bf [18]

:[17]
push.v self.image_alpha
pushi.e 0
cmp.i.v GT
b [19]

:[18]
push.e 0

:[19]
bf [end]

:[20]
push.v self.image_alpha
push.d 0.05
sub.d.v
pop.v.v self.image_alpha

:[end]