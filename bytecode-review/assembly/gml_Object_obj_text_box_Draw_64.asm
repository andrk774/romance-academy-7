.localvar 0 arguments

:[0]
push.v self.comenzar
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
call.i draw_self(argc=0)
popz.v
push.v self.fuente
call.i draw_set_font(argc=1)
popz.v
push.v self.chibi
pushi.e 1
cmp.i.v EQ
bf [5]

:[2]
pushi.e 23
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [4]

:[3]
pushi.e 23
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
push.v self.y
push.v self.x
call.i instance_create_depth(argc=4)
popz.v

:[4]
push.i 8388736
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 400
conv.i.v
pushi.e 26
conv.i.v
push.v self.text_draw
call.i string_upper(argc=1)
push.v self.y
pushi.e 13
add.i.v
push.v self.x
pushi.e 135
add.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 400
conv.i.v
pushi.e 26
conv.i.v
push.v self.text_draw
call.i string_upper(argc=1)
push.v self.y
pushi.e 13
add.i.v
push.v self.x
pushi.e 134
add.i.v
call.i draw_text_ext(argc=5)
popz.v
push.i 16777215
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 400
conv.i.v
pushi.e 26
conv.i.v
push.v self.text_draw
call.i string_upper(argc=1)
push.v self.y
pushi.e 13
add.i.v
push.v self.x
pushi.e 132
add.i.v
call.i draw_text_ext(argc=5)
popz.v
b [end]

:[5]
push.i 8388736
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 8
conv.i.v
pushi.e 4
conv.i.v
push.v self.text_draw
call.i string_upper(argc=1)
push.v self.y
pushi.e 13
add.i.v
push.v self.x
pushi.e 21
add.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 8
conv.i.v
pushi.e 4
conv.i.v
push.v self.text_draw
call.i string_upper(argc=1)
push.v self.y
pushi.e 13
add.i.v
push.v self.x
pushi.e 20
add.i.v
call.i draw_text_ext(argc=5)
popz.v
push.i 16777215
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 8
conv.i.v
pushi.e 4
conv.i.v
push.v self.text_draw
call.i string_upper(argc=1)
push.v self.y
pushi.e 13
add.i.v
push.v self.x
pushi.e 18
add.i.v
call.i draw_text_ext(argc=5)
popz.v

:[end]