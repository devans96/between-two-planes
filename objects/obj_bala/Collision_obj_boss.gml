/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

audio_play_sound(snd_acerto_bala,20,0)
if (!other.morrendo)
{
    other.vida -= 1;

    if (other.vida <= 0)
    {
        other.morrendo = true;
        other.timer = 0; // reinicia timer do boss para animação de morte
		audio_play_sound(snd_dead_boss,100,0);

    }

    instance_destroy();
}
