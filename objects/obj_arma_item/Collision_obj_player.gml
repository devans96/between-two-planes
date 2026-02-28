/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
global.tem_arma = true;

// Só executa uma vez
if (!pego) {

    pego = true;
    //persistent = true;

    if (instance_exists(obj_controlador_fase5)) {
        with (obj_controlador_fase5) {
            arma_pega = true;
        }
    }
}