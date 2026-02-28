/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Troca de dimensão ao pressionar Shift

if (keyboard_check_pressed(vk_shift))
{
    if (global.dimensao == "luz")
	{
        global.dimensao = "sombra";
		audio_play_sound(snd_transicao,1,0);

    }
	else
	{
        global.dimensao = "luz";
		
    }
}

if (iniciar_fade)
{
    fade_alpha += fade_speed;

    if (fade_alpha >= 1)
    {
        room_goto(destino_fade);
    }
}

