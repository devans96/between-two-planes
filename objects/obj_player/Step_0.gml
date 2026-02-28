
//movimentos
if (global.pausado) exit;
var key_left  = keyboard_check(vk_left) || keyboard_check(ord("A"));
var key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var key_jump  = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W"));

var _move = key_right - key_left;
hsp = _move * walkspd;

//se estiver no chão
if (!place_meeting(x, y + 1, obj_wall_parent))
{
    vsp += grv;
    vsp = clamp(vsp, -1000, 8);
} else
{
  
    if (vsp > 0) vsp = 0;
}

//pulo
if (place_meeting(x, y + 1, obj_wall_parent) && key_jump) {
    vsp = jumpspd;
	audio_play_sound(snd_jump,1,0);
	
}

//colisão horizontal
if (place_meeting(x + hsp, y, obj_wall_parent)) {
    while (!place_meeting(x + sign(hsp), y, obj_wall_parent)) {
        x += sign(hsp);
    }
    hsp = 0;
}
x += hsp;

//colisão vertical
if (place_meeting(x, y + vsp, obj_wall_parent)) {
    while (!place_meeting(x, y + sign(vsp), obj_wall_parent)) {
        y += sign(vsp);
    }
    vsp = 0;
}
y += vsp;

//movimento
var plataforma = instance_place(x, y + 2, obj_plataforma_movel_luz);

if (plataforma != noone) {
    var mov_y = plataforma.y - plataforma.yprevious;
    
    
    if (mov_y != 0) {
        y += mov_y;
    }
}

//trocando de dimensão
if (keyboard_check_pressed(vk_shift))
{
    if (global.dimensao == "luz")
        global.dimensao = "sombra";
    else
	{
        global.dimensao = "luz";
	}

    dimensao_atual = 3 - dimensao_atual;
}

//quando cair do mapa
if (y > room_height + 100) {
    room_restart();
	audio_play_sound(snd_dead,1,0);

}