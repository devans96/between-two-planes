/// @description Lógica da Arma

if (pego) {
    
    if (instance_exists(obj_player)) {
        x = obj_player.x;
        y = obj_player.y;
    }

    image_angle = point_direction(x, y, mouse_x, mouse_y);
    if (image_angle > 90 && image_angle < 270) {
        image_yscale = -1;
    } else {
        image_yscale = 1;
    }
    if (mouse_check_button_pressed(mb_right)) {

    dimensao_arma = 3 - dimensao_arma;

}

    image_index = dimensao_arma - 1;


    if (mouse_check_button_pressed(mb_left)) {
        var bala = instance_create_layer(x, y, "Instances", obj_bala);
        
        bala.direction = image_angle;
        bala.image_angle = image_angle;
        bala.speed = 10;
        
  
        bala.dimensao_bala = dimensao_arma;
        
   
        bala.image_index = dimensao_arma - 1;
		var _picth = random_range(0.7, 1.3);
		audio_play_sound(snd_tiro,20,0, , ,_picth);
    }
}