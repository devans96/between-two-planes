/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

draw_self()

var osc = sin(current_time / 200) * 3;

gpu_set_blendmode(bm_add)
//draw_set_blend_mode(bm_add);

draw_set_alpha(1);
draw_sprite_ext(sprite_index, 0, x + osc, y, 1, 1, 0, c_aqua, 0.1);

draw_set_alpha(1);
draw_sprite_ext(sprite_index, 0, x, y, 1, 1, 0, c_white, 0.1);

gpu_set_blendmode(bm_normal);


