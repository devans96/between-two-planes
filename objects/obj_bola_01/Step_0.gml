/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Movimento da bola
y += 4; // velocidade da bola (ajuste se quiser)

//Se sair da tela, destrói
if (y > room_height + 50)
{
    instance_destroy();
}

//Colisão com o player
if (place_meeting(x, y, obj_player))
{
    var p = instance_place(x, y, obj_player);
	room_restart();
	audio_pause_sound(snd_boss_theme);
	instance_destroy();
}






