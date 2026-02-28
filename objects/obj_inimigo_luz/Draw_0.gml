draw_self();
if (esta_visivel) {
    gpu_set_blendmode(bm_add);
    var cor = (minha_dimensao == 1) ? c_olive : c_purple;
    draw_circle_colour(x, y, 30, cor, c_black, false);
    gpu_set_blendmode(bm_normal);
}