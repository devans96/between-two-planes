/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Movimento da bola
y += 1;

// Se sair da tela, destrói
if (y > room_height + 50)
{
    instance_destroy();
}



if (place_meeting(x, y, obj_player))
{
    var p = instance_place(x, y, obj_player);

    if (p != noone)
    {
       
        if (dimensao == global.dimensao)
        {
            room_restart();
        }

        instance_destroy();
    }
}

if (global.dimensao == "luz")
{
    mask_index = -1;
    image_alpha = 0.1; 
}
else
{
    mask_index = spr_bola_roxa;
    image_alpha = 1.0;
	
}

