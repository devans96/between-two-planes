/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (global.dimensao == "sombra")
{
    mask_index = spr_nolight; // Desativa colisão
    image_alpha = 0.3; // Fica transparente
}
else
{
    mask_index = spr_block_light; // Ativa colisão (use sua sprite aqui)
    image_alpha = 1.0;
}

y += velocidade * direcao;

// Se passou da distância máxima, volta
if (abs(y - y_inicial) >= distancia_max)
{
    direcao *= -1;
}
var mov_y = y - yprevious;

// Se a plataforma se moveu
if (mov_y != 0) {

    // Se estiver empurrando o player
    if (place_meeting(x, y - 1, obj_player)) {

        with (obj_player) {
            y += mov_y;
        }
    }
}