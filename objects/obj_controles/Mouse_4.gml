/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

room_goto(rm_controles);


if (!instance_exists(obj_transicao))
{
    var t = instance_create_layer(0, 0, "Instances", obj_transicao);
    t.pode_trocar = true;
	audio_play_sound(snd_fase,1,0);
}



