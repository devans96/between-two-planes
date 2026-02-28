/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

var cx = display_get_gui_width()/2;
var cy = display_get_gui_height()/2;
var offset = 80;

if (menu_alpha > 0.01)
{
	draw_set_font(fnt_botao)
    draw_set_color(c_black);
    draw_set_alpha(menu_alpha * 0.8);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1);

    var cx = display_get_gui_width()/2;
    var cy = display_get_gui_height()/2;

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	draw_text(room_width/2, room_height/2 - 40, "CONTINUAR");
	draw_text(room_width/2, room_height/2, "MENU");
	draw_text(room_width/2, room_height/2 + 40, "CONTROLES");
}