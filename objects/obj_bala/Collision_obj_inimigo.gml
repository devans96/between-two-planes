/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


/// @description Colisão com o inimigo

// 'other' se refere ao inimigo que a bala acabou de tocar
if (instance_exists(other)) {
    
    // 1. Checa se a cor da bala bate com a cor do inimigo
    var cor_correta = (dimensao_bala == other.minha_dimensao);
    
    // 2. Checa se o inimigo está na dimensão ativa (usando a variável que criamos acima)
    var inimigo_ativo = other.esta_visivel;

    if (cor_correta && inimigo_ativo) {
        instance_destroy(other); // Mata o inimigo
        instance_destroy();      // Destrói a bala
		audio_play_sound(snd_explodiu,20,0);
    } else {
        // Se a cor for errada OU o inimigo estiver "em outra dimensão" (transparente)
        // a bala simplesmente ignora a colisão e passa direto.
    }
}

