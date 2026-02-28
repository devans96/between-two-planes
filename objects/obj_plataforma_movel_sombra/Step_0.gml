/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (global.dimensao == "luz")
{
    mask_index = spr_noshadow; // Desativa colisão
    image_alpha = 0.3; // Fica transparente
}
else
{
    mask_index = spr_block_shadow; // Ativa colisão (use sua sprite aqui)
    image_alpha = 1.0;
}


x += velocidade * direcao;

// Se passou da distância máxima, volta
if (abs(x - x_inicial) >= distancia_max)
{
    direcao *= -1;
}

var mov_x = x - xprevious;

if (mov_x != 0)
{
    with (obj_player)
    {
        if (place_meeting(x, y + 1, other))
        {
            hsp += mov_x;
        }
    }
}