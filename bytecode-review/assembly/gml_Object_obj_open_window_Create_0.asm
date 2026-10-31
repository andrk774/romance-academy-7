.localvar 0 arguments

:[0]
pushi.e 1
pop.v.i self.depth
pushi.e 0
pop.v.i self.image_speed
push.s "Abrir Explorador."@583
pop.v.s self.text
pushi.e 0
pop.v.i self.comenzar
pushbltn.v self.os_type
pushi.e 0
cmp.i.v EQ
bf [5]

:[1]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [3]

:[2]
pushi.e 0
pop.v.i self.image_index
b [4]

:[3]
pushi.e 1
pop.v.i self.image_index

:[4]
b [end]

:[5]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [7]

:[6]
pushi.e 2
pop.v.i self.image_index
b [end]

:[7]
pushi.e 3
pop.v.i self.image_index

:[end]