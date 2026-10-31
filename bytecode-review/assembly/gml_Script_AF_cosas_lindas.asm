.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Me gustan mucho las mascotas"@101
pop.v.s self.opcion_1
push.s "¡¿YA DIJE CALAMARES?!"@102
pop.v.s self.opcion_2
push.s "¡Ranas!"@103
pop.v.s self.opcion_3
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "I really like pets"@104
pop.v.s self.opcion_1
push.s "Did I mention squid ?!"@105
pop.v.s self.opcion_2
push.s "Frogs!"@106
pop.v.s self.opcion_3
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Я очень люблю домашних животных"@107
pop.v.s self.opcion_1
push.s "Я уже говорил, кальмары?!"@108
pop.v.s self.opcion_2
push.s "Лягушки!"@109
pop.v.s self.opcion_3
b [7]

:[6]
push.s "Eu realmente gosto de animais de estimação"@110
pop.v.s self.opcion_1
push.s "Eu mencionei lula?!"@111
pop.v.s self.opcion_2
push.s "Rãs!"@112
pop.v.s self.opcion_3

:[7]
push.s "cosas_lindas"@92
pop.v.s self.scr
push.v self.scr
push.v self.opcion_3
push.v self.opcion_2
push.v self.opcion_1
pushi.e 3
conv.i.v
call.i scr_opciones(argc=5)
popz.v

:[end]