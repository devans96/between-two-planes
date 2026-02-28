if (arma_pega && !inimigos_spawnados) {

    inimigos_spawnados = true;
    inimigos_restantes = 20;

    for (var i = 0; i < 10; i++) {

    var _x = irandom_range(50, room_width - 50);
    var _y = -irandom_range(50, 200);

    var inimigo = instance_create_layer(_x, _y, "Instances",obj_inimigo)
	var inimigo_luz = instance_create_layer(_x, _y, "Instances",obj_inimigo_luz);
inimigo.modo_invasao = true;
inimigo_luz.modo_invasao = true;
}
}

if (inimigos_spawnados && inimigos_restantes <= 0) {

    if (instance_exists(obj_transicao)) {
        with (obj_transicao) {
            pode_trocar = true;
        }
    }
    else {
        var t = instance_create_layer(0, 0, "Instances", obj_transicao);
        t.pode_trocar = true;
		audio_play_sound(snd_fase,1,0);
    }
}
