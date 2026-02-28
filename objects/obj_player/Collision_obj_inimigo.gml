if (other.esta_visivel)
{
    audio_play_sound(snd_dead, 1, 0);
	audio_pause_sound(snd_boss_theme);
    room_restart();
}
