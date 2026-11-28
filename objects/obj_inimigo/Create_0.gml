/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


//Criando as variaveis do inimigo
vida = 30;
vida_max = 30;

//criando um metodo de tirar a vida do inimigo
tira_vida = function()
{
    if(vida <= 0)
    {
        //se minha vida for menor ou igual a zero
        //então eu destruo o inimigo
        instance_destroy();
    }
}
