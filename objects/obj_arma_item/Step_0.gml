/// @description Lógica da Arma

if (pego) {
    // 1. SEGUIR O PLAYER
    // (Verificamos se o player existe para não dar erro caso ele morra)
    if (instance_exists(obj_player)) {
        x = obj_player.x;
        y = obj_player.y;
    }

    // 2. APONTAR PARA O MOUSE
    image_angle = point_direction(x, y, mouse_x, mouse_y);

    // Ajuste para a arma não ficar de ponta-cabeça ao olhar para a esquerda
    if (image_angle > 90 && image_angle < 270) {
        image_yscale = -1;
    } else {
        image_yscale = 1;
    }

    // 3. TROCA DE DIMENSÃO DA ARMA (Botão Direito)
    // Isso é independente do Shift do player
    if (mouse_check_button_pressed(mb_right)) {

    dimensao_arma = 3 - dimensao_arma;

}

    // Define o frame da arma baseado na SUA própria dimensão
    // Frame 0 se dimensao_arma for 1, Frame 1 se for 2
    image_index = dimensao_arma - 1;

    // 4. ATIRAR (Botão Esquerdo)
    if (mouse_check_button_pressed(mb_left)) {
        var bala = instance_create_layer(x, y, "Instances", obj_bala);
        
        bala.direction = image_angle;
        bala.image_angle = image_angle; // Faz a bala apontar para onde voa
        bala.speed = 10;
        
        // A bala recebe a dimensão atual da ARMA
        bala.dimensao_bala = dimensao_arma;
        
        // Define o frame da bala para coincidir com a cor da arma
        bala.image_index = dimensao_arma - 1;
		var _picth = random_range(0.7, 1.3);
		audio_play_sound(snd_tiro,20,0, , ,_picth);
    }
}