/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//me desenhando
draw_self()



//alinhando texto horizontal
draw_set_halign(1);

//alinhando texto vertical
draw_set_valign(1);

//colocando font
draw_set_font(fnt_botao);

//colocando texto
draw_text_transformed(x,y,"VOLTAR",1, 1,0);
//draw_text(x, y, texto);


//finalizendo draw_set
draw_set_halign(-1);
draw_set_valign(-1);
draw_set_font(-1);


