.localvar 0 arguments

:[0]
push.v self.comenzar
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
push.v self.caracteres
pushi.e 0
conv.i.v
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_copy(argc=3)
pop.v.v self.text_draw
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_char_at(argc=2)
pop.v.v global.letra
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v LT
bf [3]

:[2]
push.v self.caracteres
push.v self.velocidad
add.v.v
pop.v.v self.caracteres
b [4]

:[3]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
pop.v.v self.caracteres

:[4]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [6]

:[5]
push.v self.linea
push.v self.final
cmp.v.v NEQ
b [7]

:[6]
push.e 0

:[7]
bf [14]

:[8]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [12]

:[9]
push.v self.linea
push.e 1
add.i.v
pop.v.v self.linea
pushi.e 0
pop.v.i self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.sonido
pushbltn.v self.undefined
cmp.v.v NEQ
bf [11]

:[10]
pushi.e 0
conv.i.v
pushi.e 100
conv.i.v
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.sonido
call.i audio_play_sound(argc=3)
popz.v

:[11]
b [14]

:[12]
push.v self.saltar
pushi.e 1
cmp.i.v EQ
bf [14]

:[13]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
pop.v.v self.caracteres

:[14]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [16]

:[15]
push.v self.linea
push.v self.final
cmp.v.v NEQ
b [17]

:[16]
push.e 0

:[17]
bf [21]

:[18]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
not.b
bf [20]

:[19]
pushi.e 19
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
push.v self.y
push.v self.x
call.i instance_create_depth(argc=4)
popz.v

:[20]
b [23]

:[21]
pushi.e 19
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [23]

:[22]
pushi.e 19
conv.i.v
call.i instance_destroy(argc=1)
popz.v

:[23]
push.v self.linea
push.v self.final
cmp.v.v EQ
bf [26]

:[24]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [26]

:[25]
push.v self.fin_m
pushi.e 1
cmp.i.v EQ
b [27]

:[26]
push.e 0

:[27]
bf [end]

:[28]
push.s "AF_"@451
push.v self.scr
add.v.s
pop.v.v self.AF_script
push.v self.AF_script
call.i asset_get_index(argc=1)
call.i script_exists(argc=1)
conv.v.b
bf [end]

:[29]
push.v self.AF_script
call.i asset_get_index(argc=1)
call.i script_execute(argc=1)
popz.v
pushi.e 0
pop.v.i self.fin_m

:[end]