/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//criando variaveis para a transição
seq_inst = layer_sequence_create("sq", 0, 0, sq_transicao)
//Criando uma variavel de sala
sala_destino = noone;
//criando uma variavel booleana 
trocou = false;
pode_trocar = false;

//Criando nosso metodo de transição
cria_transicao = function()
{
    //rodando if da transição dentro do nosso metodo
    if(!trocou && sala_destino != noone)
    {
        //se not trocou && sala destino for diferente ou igual a noone
        trocou = true;
        //então trocou passa a ser true
        room_goto(sala_destino);
        //e room_goto chama a variavel sala destino
    }
}

atualiza_transicao = function()
{
    if (pode_trocar)
    {
        //se pode trocar e false
        //então ele chama o metodo cria_transicao 
        cria_transicao();
    }

    if (layer_sequence_exists("sq", seq_inst))
    {
        //se existe um asset chamado "sq" e existe uma sequence create chamada seq_inst
        if (layer_sequence_is_finished(seq_inst))
        {
            //ele informa informa que essa sequence foi finalizada
            layer_sequence_destroy(seq_inst);
            //ele destroi a sequence e depois o objeto 
            instance_destroy();
        }
    }
    else if(trocou)
    {
        //se não trocou ele destroi 
        instance_destroy();
    }
}