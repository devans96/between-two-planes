/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (!morrendo)
{
    x += vel * direcao;

    if (x < 20 || x > room_width - 20)
    {
        direcao *= -1;

        // Aumenta velocidade aos poucos
        vel += 0.2;

        // Limite máximo
        vel = clamp(vel, 0, 2.5);
    }
}
if (!morrendo)
{
    timer++;

    if (timer >= tempo_estado)
    {
        timer = 0;
        estado++;

        if (estado > 2)
            estado = 0;
    }
}

//bola amarela		
if (estado == 0 && timer mod 40 == 0)
{
    var b = instance_create_layer(x, y-20 + 0, "Instances", obj_bola_01);

    if (irandom(1) == 0)
        b.dimensao = "sombra";
    else
        b.dimensao = "luz";
}


if (estado == 1 && timer == 1)
{
    for (var i = 0; i < 6; i++)
    {
        var _x = irandom_range(50, room_width - 50);
        var _y = -irandom_range(50, 200);

        var inimigo_r = instance_create_layer(_x, _y, "Instances", obj_inimigo);
		var inimigo_y = instance_create_layer(_x, _y, "Instances", obj_inimigo_luz);
        inimigo_r.modo_invasao = true;
		inimigo_y.modo_invasao = true;
    }
}

if (estado == 2 && timer == 1)
{
    for (var i = 0; i < 4; i++)
    {
        var raio = instance_create_layer(irandom(room_width), 0, "Instances", obj_luz_kill);
		raio.image_xscale = 1; // largura
		raio.image_yscale = 8; // altura
    }
}
if (morrendo)
{
    timer++;

    // Pisca a cada 6 frames
    if (timer mod 6 == 0)
        image_alpha = 1 - image_alpha;

    // Depois de 2 segundos morrendo
    if (timer >= room_speed * 2)
    {
        // Chama transição para o menu
        with (obj_game)
        {
            iniciar_fade = true;
            destino_fade = rm_menu; // coloque o nome da sua room de menu
        }

        instance_destroy();
		audio_pause_sound(snd_boss_theme);
    }
}

