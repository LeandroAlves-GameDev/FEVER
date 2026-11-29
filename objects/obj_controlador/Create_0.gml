/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


//variavel que faz eu ganhar pontos
//risco_perda = 0;   
//variavel que define meu risco de perda
//max_risco = 100;
player_invocado = false;
colapsou = false;
risco_passivo = 0;
game_over_ativado = false;

//Criando uma variavel de tempo para o spawn dos inimigos
timer_spawn = 120;
//criando um limitador de inimigo 
limite_inimigos = 8;


//Criando um metodo para registrar os pontos
registrar_ganho = function(_pontos, _risco)
{
    
    var _total = _pontos;
    if (global.upgrades.coleta_arriscada == 1) _total += 1;
    if (global.upgrades.ganho_febril == 1)     _total += 1;
    if (global.upgrades.cobica_curta == 1)     _total += 2;
    if (global.upgrades.tudo_ou_nada == 1)     _total += 3;
    if (global.upgrades.corte_de_ganho == 1)   _total = max(1, _total - 1);
    global.pontos_ganho += _total;
    //deixando suave o risco perda
    
    
    global.risco_perda = clamp(global.risco_perda + _risco, 0, global.max_risco);
    if(global.risco_perda >= global.max_risco)
    {
        //se meu risco perda for maior que max_risco
        colapsou = true;
        //então eu colapsei
    }
    
    return _total;
}


//criando o metodo que invoca meu jogador na room
invoca_player = function()
{
    if(mouse_check_button_pressed(mb_left))
    {
        //se o botão esquerdo do mouse foi pressionado 
        //então ele roda o seguinte if
        if (!player_invocado && global.risco_perda < global.max_risco) 
        {
        	//se meu risco de perda for menor que max risco
            //então eu crio meu player
            instance_create_layer(mouse_x, mouse_y, "Player", obj_player);
            player_invocado = true;
            
            var _risco_invocar = 1;
            global.risco_perda = clamp(global.risco_perda + _risco_invocar, 0, global.max_risco);
            if (global.risco_perda >= global.max_risco)
            {
                colapsou = true;
            }
            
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

verificar_game_over = function()
{
    if (game_over_ativado) exit;

    if (colapsou || global.risco_perda >= global.max_risco)
    {
        colapsou = true;
        game_over_ativado = true;

        if (instance_exists(obj_hud)) instance_destroy(obj_hud);

        if (!instance_exists(obj_transicao))
        {
            var _transicao = instance_create_depth(0, 0, -1000, obj_transicao);
            _transicao.sala_destino = rm_gameover;
        }
        else
        {
            room_goto(rm_gameover);
        }
    }
}