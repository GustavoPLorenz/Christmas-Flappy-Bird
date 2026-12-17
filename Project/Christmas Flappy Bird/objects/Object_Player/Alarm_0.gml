var Height = irandom_range(6,16)*12.8

var Up = instance_create_layer(512, Height-40+global.Speed, "Instances", Object_Grinch)
var Down = instance_create_layer(512, Height+40-global.Speed, "Instances", Object_Grinch)

Up.image_yscale = -1