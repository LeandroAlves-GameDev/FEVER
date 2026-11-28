/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


pontos_ganho = 0;
//variavel que faz eu ganhar pontos
risco_perda = 0;   
//variavel que define meu risco de perda
max_risco = 100;



//criando o metodo que invoca meu jogador na room
invoca_player = function()
{
    if(mouse_check_button_pressed(mb_left))
    {
        //se o botão esquerdo do mouse foi pressionado 
        //então ele roda o seguinte if
        if (risco_perda < max_risco) 
        {
        	//se meu risco de perda for menor que max risco
            //então eu crio meu player
            instance_create_layer(mouse_x, mouse_y, "Player", obj_player);
            pontos_ganho += 10;
            //se eu invoco então eu ganho
            risco_perda += 15;
            //porém eu aumento o risco de perda
        }
    }
}