/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
//if (room != rm_sala_preboss) exit;
// Animação de fade

if (subindo) {
    image_alpha += velocidade_alpha;
    if (image_alpha >= alpha_max) {
        image_alpha = alpha_max;
        subindo = false;
		audio_play_sound(snd_raio,20,0,0.2,0.6,1.5);
    }
} else {
    image_alpha -= velocidade_alpha;
    if (image_alpha <= alpha_min) {
        image_alpha = alpha_min;
        subindo = true;
    }
}

if (image_alpha >= 0.95) {
    if (place_meeting(x, y, obj_player)) {
        with (obj_player) {
            room_restart(); // ou sua lógica de morte
			audio_play_sound(snd_dead,1,0);
			audio_pause_sound(snd_boss_theme);

        }
    }
}
