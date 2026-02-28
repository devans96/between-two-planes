// ========================================
// SEGURANÇA
// ========================================
if (!instance_exists(obj_player)) {
    hspeed = 0;
    vspeed = 0;
    exit;
}

if (obj_player.dimensao_atual != minha_dimensao) {

    esta_visivel = false;
    image_alpha = 0.3;
	

    var _dir_origem = point_direction(x, y, x_inicial, y_inicial);

    if (point_distance(x, y, x_inicial, y_inicial) > 1) {
        hspeed = lengthdir_x(velocidade_perseguicao, _dir_origem);
        vspeed = lengthdir_y(velocidade_perseguicao, _dir_origem);
		
    } else {
        hspeed = 0;
        vspeed = 0;
    }

}
else
{
    // ========================================
    // DIMENSÃO CORRETA → IA NORMAL
    // ========================================

    esta_visivel = true;
    image_alpha = 1;

    var _dist = distance_to_object(obj_player);

    // 🔥 MODO INVASÃO IGNORA DISTÂNCIA
    if (modo_invasao || _dist <= raio_deteccao) {
		
        var _dir = point_direction(x, y, obj_player.x, obj_player.y);

        hspeed = lengthdir_x(velocidade_perseguicao, _dir);
        vspeed = lengthdir_y(velocidade_perseguicao, _dir);
		audio_play_sound(snd_perigo,10,0,);
		if (esta_visivel = false){
			audio_pause_sound(snd_perigo);
		}

    }
    else
    {
        // Volta para origem

        var _dir_origem = point_direction(x, y, x_inicial, y_inicial);

        if (point_distance(x, y, x_inicial, y_inicial) > 1) {
            hspeed = lengthdir_x(velocidade_perseguicao, _dir_origem);
            vspeed = lengthdir_y(velocidade_perseguicao, _dir_origem);
			
        } else {
            hspeed = 0;
            vspeed = 0;
        }
    }
}

// ========================================
// MOVIMENTO
// ========================================
x += hspeed;
y += vspeed;

// ========================================
// FLUTUAÇÃO (SÓ QUANDO PARADO)
// ========================================
tempo_flutuar += frequencia;

if (hspeed == 0 && vspeed == 0) {
    y = y_inicial + sin(tempo_flutuar) * amplitude;
}