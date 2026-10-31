.localvar 0 arguments

:[0]
push.v self.tipo
pushi.e 1
cmp.i.v EQ
bf [7]

:[1]
pushi.e 5
pop.v.i self.sprite_index
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [4]

:[2]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [4]

:[3]
push.v self.image_alpha
pushi.e 1
cmp.i.v EQ
b [5]

:[4]
push.e 0

:[5]
bf [7]

:[6]
call.i room_goto_next(argc=0)
popz.v

:[7]
push.v self.tipo
pushi.e 2
cmp.i.v EQ
bf [14]

:[8]
pushi.e 7
pop.v.i self.sprite_index
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [11]

:[9]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [11]

:[10]
push.v self.image_alpha
pushi.e 1
cmp.i.v EQ
b [12]

:[11]
push.e 0

:[12]
bf [14]

:[13]
pushi.e 90
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[14]
push.v self.tipo
pushi.e 3
cmp.i.v EQ
bf [end]

:[15]
pushi.e 6
pop.v.i self.sprite_index
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [18]

:[16]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [18]

:[17]
push.v self.image_alpha
pushi.e 1
cmp.i.v EQ
b [19]

:[18]
push.e 0

:[19]
bf [end]

:[20]
pushi.e 15
conv.i.v
pushi.e 5
conv.i.v
call.i irandom_range(argc=2)
pushi.e 10
conv.i.v
pushi.e 0
conv.i.v
call.i irandom_range(argc=2)
call.i choose(argc=2)
pop.v.v global.dado
pushglb.v global.dado
pushi.e 7
cmp.i.v EQ
bf [22]

:[21]
pushi.e 7
conv.i.v
call.i room_goto(argc=1)
popz.v
call.i audio_stop_all(argc=0)
popz.v
b [end]

:[22]
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 24
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[end]