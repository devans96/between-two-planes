/// @description Desenhar com Brilho Roxo

draw_self(); // Desenha a sprite do inimigo

if (esta_visivel) {
    gpu_set_blendmode(bm_add);
    
    // Cor roxa para identificar a dimensão de sombra
    var cor_sombra = c_purple; 
    
    // Desenha o brilho redondo com blur (cor para preto no modo bm_add)
    draw_circle_colour(x, y, 40, cor_sombra, c_black, false);
    
    gpu_set_blendmode(bm_normal);
}