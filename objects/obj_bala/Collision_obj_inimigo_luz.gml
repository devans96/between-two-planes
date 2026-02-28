/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (instance_exists(other)) {

    var cor_correta = (dimensao_bala == other.minha_dimensao);
    
    var inimigo_ativo = other.esta_visivel;

    if (cor_correta && inimigo_ativo) {
        instance_destroy(other);
        instance_destroy();
		audio_play_sound(snd_explodiu,20,0);
    } else {

    }
}