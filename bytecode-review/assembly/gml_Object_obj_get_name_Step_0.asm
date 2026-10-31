.localvar 0 arguments

:[0]
push.v self.active
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
push.v self.set
pushi.e 1
cmp.i.v EQ
bf [10]

:[2]
push.s "interfaz.ini"@399
conv.s.v
call.i ini_open(argc=1)
popz.v
push.s "ES"@4
conv.s.v
push.s "Idioma"@301
conv.s.v
push.s "Interfaz"@302
conv.s.v
call.i ini_read_string(argc=3)
pop.v.v global.idioma
call.i ini_close(argc=0)
popz.v
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [4]

:[3]
push.s "Ingresa tu nombre:"@400
pop.v.s self.nombre
push.s "Presione ENTER para confirmar."@402
pop.v.s self.confirmacion
b [9]

:[4]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [6]

:[5]
push.s "Enter your name:"@404
pop.v.s self.nombre
push.s "Press ENTER to confirm."@405
pop.v.s self.confirmacion
b [9]

:[6]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [8]

:[7]
push.s "Введите свое имя:"@406
pop.v.s self.nombre
push.s "Нажмите ENTER для подтверждения."@407
pop.v.s self.confirmacion
b [9]

:[8]
push.s "Digite seu nome:"@408
pop.v.s self.nombre
push.s "Pressione ENTER para confirmar."@409
pop.v.s self.confirmacion

:[9]
pushi.e 0
pop.v.i self.set

:[10]
push.v self.Text
call.i string_length(argc=1)
pop.v.v self.lenght
pushi.e 32
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
bf [12]

:[11]
push.v self.Text
pop.v.v self.keyboard_string

:[12]
pushi.e 8
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
bf [14]

:[13]
pushi.e 0
pop.v.i self.confirmado
push.i 16777215
pop.v.i self.image_blend
pushi.e 1
pop.v.i self.set
pushi.e 0
pop.v.i self.save

:[14]
push.v self.lenght
pushi.e 6
cmp.i.v LT
bf [16]

:[15]
pushi.e 6
conv.i.v
pushi.e 0
conv.i.v
pushbltn.v self.keyboard_string
call.i string_copy(argc=3)
pop.v.v self.Text
b [19]

:[16]
pushi.e 8
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
not.b
bf [18]

:[17]
push.v self.Text
pop.v.v self.keyboard_string
b [19]

:[18]
pushi.e 6
conv.i.v
pushi.e 0
conv.i.v
pushbltn.v self.keyboard_string
call.i string_copy(argc=3)
pop.v.v self.Text

:[19]
push.v self.confirmado
pushi.e 1
cmp.i.v EQ
bf [end]

:[20]
push.i 4235519
pop.v.i self.image_blend

:[end]