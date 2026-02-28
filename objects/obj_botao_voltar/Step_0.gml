/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor



var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

hover = point_in_rectangle(mx, my, bbox_left, bbox_top, bbox_right, bbox_bottom);

if (hover)
{
    scale_alvo = 1.2;
}
else
{
    scale_alvo = 1;
}

image_xscale = lerp(image_xscale, scale_alvo, 0.2);
image_yscale = image_xscale;

if (hover && mouse_check_button_pressed(mb_left))
{
    image_xscale = 1.2;
}


