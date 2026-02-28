/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (global.dimensao == "sombra")
{
    mask_index = spr_nolight; 
    image_alpha = 0.3;
}
else
{
    mask_index = spr_block_light;
    image_alpha = 1.0;
}

y += velocidade * direcao;

if (abs(y - y_inicial) >= distancia_max)
{
    direcao *= -1;
}
var mov_y = y - yprevious;

if (mov_y != 0) {

   
    if (place_meeting(x, y - 1, obj_player)) {

        with (obj_player) {
            y += mov_y;
        }
    }
}