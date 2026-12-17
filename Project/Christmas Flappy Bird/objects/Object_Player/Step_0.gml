if(Started == false && keyboard_check(vk_space)){
	Gravity = 0.14
	YSpeed = -3
	global.Speed = 1
	Started = true
	Object_Space.sprite_index = Sprite_None
}

YSpeed += Gravity 
y+= YSpeed

if(keyboard_check_pressed(vk_space) && global.Lifes >0){
	YSpeed = -2.5
}

if(alarm[0] < 0 && Started=true && global.Lifes > 0){
	alarm[0] = 300 - 50*global.Speed
}

if(global.Lifes == 0){
	global.Speed = 0
	x+=1
	Object_Space.sprite_index = Sprite_Space
	if(keyboard_check_pressed(vk_space) && y>144){
		room_restart()
	}
}

if(y<0 && sprite_index = Sprite_Player){
	instance_create_layer(x,y,"instances",Object_Gift)
	sprite_index = Sprite_Player_Damage
	alarm[1] = 50
	global.Lifes -=1
	YSpeed = 0
}
if(y>248 && global.Lifes>0){
	if(sprite_index = Sprite_Player){
		sprite_index = Sprite_Player_Damage
		instance_create_layer(x,y,"instances",Object_Gift)
		alarm[1] = 50
		global.Lifes -=1
	}
	YSpeed = -3
}