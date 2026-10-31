.localvar 0 arguments

:[0]
pushbltn.v self.os_type
pushi.e 0
cmp.i.v EQ
bf [36]

:[1]
push.v self.comenzar
pushi.e 1
cmp.i.v EQ
bf [35]

:[2]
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
bf [4]

:[3]
push.v self.caracteres
push.v self.velocidad
add.v.v
pop.v.v self.caracteres
b [5]

:[4]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
pop.v.v self.caracteres

:[5]
pushi.e 32
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [7]

:[6]
push.v self.linea
push.v self.final
cmp.v.v NEQ
b [8]

:[7]
push.e 0

:[8]
bf [16]

:[9]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [14]

:[10]
push.v self.linea
push.e 1
add.i.v
pop.v.v self.linea
pushi.e 0
pop.v.i self.caracteres
push.v self.voz
pushi.e 1
cmp.i.v EQ
bf [13]

:[11]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.sonido
call.i audio_exists(argc=1)
conv.v.b
bf [13]

:[12]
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

:[13]
b [16]

:[14]
push.v self.saltar
pushi.e 1
cmp.i.v EQ
bf [16]

:[15]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
pop.v.v self.caracteres

:[16]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [18]

:[17]
push.v self.linea
push.v self.final
cmp.v.v NEQ
b [19]

:[18]
push.e 0

:[19]
bf [24]

:[20]
pushi.e 32
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
not.b
bf [23]

:[21]
pushi.e 19
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [23]

:[22]
pushi.e 19
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
push.v self.y
push.v self.x
call.i instance_create_depth(argc=4)
popz.v

:[23]
b [26]

:[24]
pushi.e 19
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [26]

:[25]
pushi.e 19
conv.i.v
call.i instance_destroy(argc=1)
popz.v

:[26]
push.v self.linea
push.v self.final
cmp.v.v EQ
bf [29]

:[27]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [29]

:[28]
push.v self.fin_m
pushi.e 1
cmp.i.v EQ
b [30]

:[29]
push.e 0

:[30]
bf [33]

:[31]
push.s "AF_"@451
push.v self.scr
add.v.s
pop.v.v self.AF_script
push.v self.AF_script
call.i asset_get_index(argc=1)
call.i script_exists(argc=1)
conv.v.b
bf [33]

:[32]
push.v self.AF_script
call.i asset_get_index(argc=1)
call.i script_execute(argc=1)
popz.v
pushi.e 0
pop.v.i self.fin_m

:[33]
push.s "IDLE_"@454
push.v self.scr
add.v.s
pop.v.v self.IDLE_script
push.v self.IDLE_script
call.i asset_get_index(argc=1)
call.i script_exists(argc=1)
conv.v.b
bf [35]

:[34]
push.v self.linea
push.v self.IDLE_script
call.i asset_get_index(argc=1)
call.i script_execute(argc=2)
popz.v

:[35]
b [end]

:[36]
push.v self.comenzar
pushi.e 1
cmp.i.v EQ
bf [end]

:[37]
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
bf [39]

:[38]
push.v self.caracteres
push.v self.velocidad
add.v.v
pop.v.v self.caracteres
b [40]

:[39]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
pop.v.v self.caracteres

:[40]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [42]

:[41]
push.v self.linea
push.v self.final
cmp.v.v NEQ
b [43]

:[42]
push.e 0

:[43]
bf [51]

:[44]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [49]

:[45]
push.v self.linea
push.e 1
add.i.v
pop.v.v self.linea
pushi.e 0
pop.v.i self.caracteres
push.v self.voz
pushi.e 1
cmp.i.v EQ
bf [48]

:[46]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.sonido
call.i audio_exists(argc=1)
conv.v.b
bf [48]

:[47]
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

:[48]
b [51]

:[49]
push.v self.saltar
pushi.e 1
cmp.i.v EQ
bf [51]

:[50]
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
pop.v.v self.caracteres

:[51]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [53]

:[52]
push.v self.linea
push.v self.final
cmp.v.v NEQ
b [54]

:[53]
push.e 0

:[54]
bf [59]

:[55]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
not.b
bf [58]

:[56]
pushi.e 19
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [58]

:[57]
pushi.e 19
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
push.v self.y
push.v self.x
call.i instance_create_depth(argc=4)
popz.v

:[58]
b [61]

:[59]
pushi.e 19
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [61]

:[60]
pushi.e 19
conv.i.v
call.i instance_destroy(argc=1)
popz.v

:[61]
push.v self.linea
push.v self.final
cmp.v.v EQ
bf [64]

:[62]
push.v self.caracteres
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.text
call.i string_length(argc=1)
cmp.v.v EQ
bf [64]

:[63]
push.v self.fin_m
pushi.e 1
cmp.i.v EQ
b [65]

:[64]
push.e 0

:[65]
bf [68]

:[66]
push.s "AF_"@451
push.v self.scr
add.v.s
pop.v.v self.AF_script
push.v self.AF_script
call.i asset_get_index(argc=1)
call.i script_exists(argc=1)
conv.v.b
bf [68]

:[67]
push.v self.AF_script
call.i asset_get_index(argc=1)
call.i script_execute(argc=1)
popz.v
pushi.e 0
pop.v.i self.fin_m

:[68]
push.s "IDLE_"@454
push.v self.scr
add.v.s
pop.v.v self.IDLE_script
push.v self.IDLE_script
call.i asset_get_index(argc=1)
call.i script_exists(argc=1)
conv.v.b
bf [end]

:[69]
push.v self.linea
push.v self.IDLE_script
call.i asset_get_index(argc=1)
call.i script_execute(argc=2)
popz.v

:[end]