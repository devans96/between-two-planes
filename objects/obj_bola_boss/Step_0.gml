/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Movimento da bola
y += 1; // velocidade da bola (ajuste se quiser)

// Se sair da tela, destrói
if (y > room_height + 50)
{
    instance_destroy();
}


// ================================
// COLISÃO COM PLAYER
// ================================

if (place_meeting(x, y, obj_player))
{
    var p = instance_place(x, y, obj_player);

    if (p != noone)
    {
        // Só mata se for da mesma dimensão
        if (dimensao == global.dimensao)
        {
            room_restart();
        }

        instance_destroy();
    }
}

if (global.dimensao == "luz")
{
    mask_index = -1; // Desativa colisão
    image_alpha = 0.1; // Fica transparente
}
else
{
    mask_index = spr_bola_roxa; // Ativa colisão (use sua sprite aqui)
    image_alpha = 1.0;
	
}

