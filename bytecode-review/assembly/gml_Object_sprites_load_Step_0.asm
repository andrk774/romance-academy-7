.localvar 0 arguments

:[0]
pushi.e 1
pop.v.i self.image_speed
push.v self.sprite
pop.v.v self.sprite_index
push.v self.sprite
pushi.e 100
mul.i.v
push.v self.sprites_total
div.v.v
pop.v.v self.load_charge

:[end]