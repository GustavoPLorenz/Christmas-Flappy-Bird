if(sprite_index == Sprite_Player){
	instance_create_layer(x,y,"instances",Object_Gift)
	sprite_index = Sprite_Player_Damage
	alarm[1] = 50
	global.Lifes -=1
}