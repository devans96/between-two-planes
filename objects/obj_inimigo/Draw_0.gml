/// @description Desenhar com Brilho Roxo

draw_self();

if (esta_visivel) {
    gpu_set_blendmode(bm_add);
    
 
    var cor_sombra = c_purple; 
 
    draw_circle_colour(x, y, 40, cor_sombra, c_black, false);
    
    gpu_set_blendmode(bm_normal);
}