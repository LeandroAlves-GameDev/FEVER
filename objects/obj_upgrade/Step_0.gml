/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//só vai rodar algo se eu estou ativo 
if(!ativo) exit;
    

//Criando um sistema para desbloquear os proximos upgrades
var _mouse_acima = position_meeting(mouse_x, mouse_y, id)
//verificando se a posiçao do mouse está sobre meu id do objeto 
var mouse_clique = mouse_check_button_pressed(mb_left);
var _nome_chave = string_replace(string(variavel), "global.", "");

//fazendo o if de verificação se o mouse está clicando e está acima do id
if(_mouse_acima)
{
    //chamando meu efeito mola
    //efeito_mola(1.4, 1.4)
    if (!instance_exists(cria_caixa_dialogo)) 
    {
        //se eu estou encima da habilidade, então ele cria a minha caixa de dialogo 
        cria_caixa_dialogo = instance_create_layer(x, y, "Dialogo", obj_caixa_dialogo);
        cria_caixa_dialogo.image_xscale = .5;
        cria_caixa_dialogo.image_yscale = 1.5;
        cria_caixa_dialogo.nome = variavel;
        cria_caixa_dialogo.descricao = descricao;
        cria_caixa_dialogo.nivel = variable_struct_exists(global.upgrades, _nome_chave) ? global.upgrades[$ _nome_chave] : 0;
        cria_caixa_dialogo.custo = custo;
    }
    else
    {
        // Garante que não fique marcada para destruir enquanto o mouse está em cima
        cria_caixa_dialogo.destroi_caixa = false;
    }
    
    if(mouse_clique)
    {
        //verificando se posso comprar o upgrade
        //vendos se tenho dinheiro
        var _compra = false;
        //criando uma variavel temporaria que por padrão e verdadeira
        var _dinheiro = variable_global_get(moedas);
        //show_message(_dinheiro);
        //mensagem de debug
        
        //verificando se tenho dinheiro para comprar a habilidade 
        if(_dinheiro >= custo && level < max_level)
        {
            //se meu dinheiro e maior ou igual a custo
            //então eu gasto meu dinheiro
            variable_global_set(moedas, _dinheiro-custo);
            
            //informando que consegui comprar
            _compra = true;
            
            //se eu comprei o upgrade então ele aumenta o level
            level++;
            
            //avisando o novo level dela
            variable_global_set(variavel, level);
            
            variable_global_set(variavel, level);
            variable_struct_set(global.upgrades, _nome_chave, level);
        }
        
        //rodando mais um if, se eu posso comprar então faz o resto do codigo
        if(_compra)
        {
            
           //vendo se pode comprar o upgrade e se e possivel liberar os alvos
           var _qtd = array_length(alvos);
           //informando que eu tenho uma lista de alvos 
           
           //se minha qtd for maior que zero
           if(_qtd > 0)
           {
               //vamos rodar um for referente ao array
               for (var i = 0; i < _qtd; i++) 
               {
               	//salvando o alvo atual que estou
                   var _atual = alvos[i];
                   
                   //informando ao atual que está liberado
                   if (instance_exists(_atual) && !_atual.ativo) 
                   {
                       //se meu for igual igual a false
                       //então ele faz com que meu ativo se torne true
                   	  _atual.ativo = true;
                   }
               }
           }
        }
    }
}
else 
{
    if(instance_exists(cria_caixa_dialogo)) 
    {
        //se meu mouse não está mais acima da habilidae
        //então eu informo que a condição destroi caixa e verdadeira 
        cria_caixa_dialogo.destroi_caixa = true;
    }
}


//retorna_mola();