.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "No sé cuál es mi clase."@130
pop.v.s self.opcion_1
push.s "También soy de la clase 3-A."@131
pop.v.s self.opcion_2
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "I do not know what my class."@132
pop.v.s self.opcion_1
push.s "I am also in class 3-A."@133
pop.v.s self.opcion_2
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Я не знаю, что мой класс."@134
pop.v.s self.opcion_1
push.s "Я тоже в классе 3-A"@135
pop.v.s self.opcion_2
b [7]

:[6]
push.s "Eu não sei o que a minha classe."@136
pop.v.s self.opcion_1
push.s "Eu também estou na classe 3-A."@137
pop.v.s self.opcion_2

:[7]
push.s "clase"@113
pop.v.s self.scr
push.v self.scr
push.s ""@138
conv.s.v
push.v self.opcion_2
push.v self.opcion_1
pushi.e 2
conv.i.v
call.i scr_opciones_no_wrong(argc=5)
popz.v

:[end]