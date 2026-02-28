/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


// Se estiver na luz, esta parede fica "fantasma"
if (global.dimensao == "luz")
{
   mask_index = spr_noshadow; 
    image_alpha = 0.3;
	
} else
{
    mask_index = spr_block_shadow;
    image_alpha = 1.0;
	
}



