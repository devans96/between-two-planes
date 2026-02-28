/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


var largura = display_get_gui_width() * 0.8;
var altura = 10;

var x1 = (display_get_gui_width() - largura) / 2;
var y1 = display_get_gui_height() - 20;

draw_set_color(c_black);
draw_rectangle(x1 - 2, y1 - 2, x1 + largura + 2, y1 + altura + 2, false);

draw_set_color(c_fuchsia);
draw_rectangle(
    x1,
    y1,
    x1 + (vida / vida_max) * largura,
    y1 + altura,
    false
);

