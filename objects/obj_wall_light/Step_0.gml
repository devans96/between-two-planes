/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


// Se estiver na sombra, esta parede fica "fantasma"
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
