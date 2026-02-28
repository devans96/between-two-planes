/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


// Alterna pausa com Q
if (keyboard_check_pressed(ord("Q")))
{
    global.pausado = !global.pausado;
}

// Controla fade do menu
if (global.pausado)
    menu_target = 1;
else
    menu_target = 0;

menu_alpha = lerp(menu_alpha, menu_target, 0.15);

if (global.pausado)
{
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    btn_hover = -1;

    var cx = display_get_gui_width()/2;
    var cy = display_get_gui_height()/2;
    var offset = 40;

    if (point_in_rectangle(mx, my, cx-100, cy-60, cx+100, cy-20))
        btn_hover = 0;

    if (point_in_rectangle(mx, my, cx-100, cy-20, cx+100, cy+20))
        btn_hover = 1;

    if (point_in_rectangle(mx, my, cx-100, cy+20, cx+100, cy+60))
        btn_hover = 2;

    if (mouse_check_button_pressed(mb_left))
    {
        if (btn_hover == 0)
            global.pausado = false;

        if (btn_hover == 1)
        {
            global.pausado = false;
            room_goto(rm_menu);
        }

        if (btn_hover == 2)
        {
            global.pausado = false;
            room_goto(rm_controles);
        }
    }
}
