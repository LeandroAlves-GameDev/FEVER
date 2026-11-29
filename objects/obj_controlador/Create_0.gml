/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


//variavel que faz eu ganhar pontos
risco_perda = 0;   
//variavel que define meu risco de perda
max_risco = 100;
player_invocado = false;
colapsou = false;
risco_passivo = 0;

//Criando uma variavel de tempo para o spawn dos inimigos
timer_spawn = 120;
//criando um limitador de inimigo 
limite_inimigos = 8;


//Criando um metodo para registrar os pontos
registrar_ganho = function(_pontos, _risco)
{
    global.pontos_ganho += _pontos;
    //nosso global.pontos_ganhos será somado ao parametro _pontos
    
    //a mesma regra se aplica ao risco perda
    risco_perda += _risco;
    //deixando suave o risco perda
    risco_perda = clamp(risco_perda, 0, max_risco);
    if(risco_perda >= max_risco)
    {
        //se meu risco perda for maior que max_risco
        colapsou = true;
        //então eu colapsei
    }
}


//criando o metodo que invoca meu jogador na room
invoca_player = function()
{
    if(mouse_check_button_pressed(mb_left))
    {
        //se o botão esquerdo do mouse foi pressionado 
        //então ele roda o seguinte if
        if (!player_invocado && risco_perda < max_risco) 
        {
        	//se meu risco de perda for menor que max risco
            //então eu crio meu player
            instance_create_layer(mouse_x, mouse_y, "Player", obj_player);
            player_invocado = true;
            //chamando meu metodo de registro
            registrar_ganho(10, 15);
            
        }
    }
}

//Criando um metodo de spawn
tempo_spawn = function()
{
    timer_spawn--;
    //fazendo eu perder o timer
    //rodando o if 
    if(instance_number(obj_inimigo) < limite_inimigos)
    {
        //se meu numero de instancia for menor que o limite de inimigos
        //então ele roda o timer de spawn e cria os inimigos
        if(timer_spawn < 0)
        {
           //se meu timer spawn for menor que zero
           
           //ele cria um sistema de escolha de lados 
           var lado = choose(1, 2, 3, 4);
           if(lado == 1)
           {
              //se o lado for igual igual a 1 
              //então ele nasce na posição -32 ou seja lado esquerdo da room 
              spawn_x = -32;
              spawn_y = random_range(0, room_height);
           }
           else if(lado == 2)
           {
              //se lado for igual igual a 2
              //então ele nasce na parte superior da room
              spawn_y = -32;
              spawn_x = random_range(0, room_width); 
           } 
           else if(lado == 3)
           {
              //se lado for igual igual a 3
              //então ele nasce na parte de baixo da room
              spawn_y = room_height + 32;
              spawn_x = random_range(0, room_width); 
           }
           else if(lado == 4)
           {
              //se lado for igual igual a 4
              //então ele nasce na parte direita da room
              spawn_x = room_width + 32;
              spawn_y = random_range(0, room_height); 
           } 
           //ele vai criar os inimigos com base na posição do spawn_x e spawn_y 
           var criando_inimigos = instance_create_layer(spawn_x, spawn_y, "Inimigos", obj_inimigo);
        }
    }
}