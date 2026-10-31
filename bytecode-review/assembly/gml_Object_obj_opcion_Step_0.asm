.localvar 0 arguments

:[0]
push.v self.no_wrong
pushi.e 0
cmp.i.v EQ
bf [2]

:[1]
push.s "A_Correct_bt_"@492
push.v self.scr
add.v.s
pop.v.v self.script

:[2]
push.v self.activo
pushi.e 1
cmp.i.v EQ
bf [10]

:[3]
push.v self.x
pushi.e 480
cmp.i.v NEQ
bf [5]

:[4]
push.v self.x
pushi.e 10
sub.i.v
pop.v.v self.x

:[5]
push.v self.mus_play
pushi.e 1
cmp.i.v EQ
bf [9]

:[6]
pushi.e 15
conv.i.v
call.i audio_is_playing(argc=1)
pushi.e 0
cmp.i.v EQ
bf [8]

:[7]
pushi.e 1
conv.i.v
pushi.e 1
conv.i.v
pushi.e 15
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[8]
pushi.e 0
pop.v.i self.mus_play

:[9]
b [end]

:[10]
push.v self.x
pushi.e 840
cmp.i.v NEQ
bf [12]

:[11]
push.v self.x
pushi.e 5
add.i.v
pop.v.v self.x
b [end]

:[12]
push.v self.correcto
pushi.e 1
cmp.i.v EQ
bf [14]

:[13]
push.v self.image_index
pushi.e 2
cmp.i.v EQ
b [15]

:[14]
push.e 0

:[15]
bf [17]

:[16]
pushi.e 1
pop.v.i 22.interactive
pushi.e 0
conv.i.v
call.i event_user(argc=1)
popz.v

:[17]
push.v self.image_index
pushi.e 3
cmp.i.v EQ
bf [end]

:[18]
pushi.e 0
conv.i.v
call.i event_user(argc=1)
popz.v

:[end]