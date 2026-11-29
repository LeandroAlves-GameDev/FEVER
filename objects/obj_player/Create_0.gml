/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


//Criando o sistema de vida do player
vida = 30;
vida_max = 30;


//criando variaveis para nosso ataque
raio_ataque = 96;  
//essa e a distancia do ataque
dano_ataque = 10;      
//esse e o dano do ataque
tempo_ataque = 45;    
//criando a variavel de tempo para o ataque
timer_ataque = tempo_ataque; 


//rodando nosso metodo de perder vida
perde_vida = function()
{
    vida -= 0.08;
    //perdendo nossa vida
    //rodando o if que tira a vida
    if(vida <= 0)
    {
        ida_skill_tree();
        instance_destroy();
        exit;
    }
}

//criando um metodo de timer
timer_de_ataque = function()
{
    timer_ataque--;
    //perdendo nosso timer
    if (timer_ataque <= 0)
    {
        //se meu timer for menor ou igual a zero
        timer_ataque = tempo_ataque;
        //então timer_ataque passa a ser o tempo_ataque
        
        //aplicando o dano no inimigo 
        with (obj_inimigo)
        {
            //informando a distancia pro dano ser aplicado 
            if (point_distance(x, y, other.x, other.y) <= other.raio_ataque)
            {
                if (instance_exists(oScreenshake))
                {
                    oScreenshake.treme = max(oScreenshake.treme, 4);
                }
                efeito_mola(1.35, 1.2);
                vida -= other.dano_ataque;
            }
        }
    }
}

//desenhando o efeito de sombre
desenha_sombra = function()
{
    //chamando a sprite da sombra
    draw_sprite(spr_sombra, 1, x, y + 7)
}



//criando um novo metodo para ir pra room da arvore ao morrer
ida_skill_tree = function()
{
    //se eu zerei a minha vida
    //então eu vou para a room arvore
    if(vida <= 0)
    {
        //rodando nosso if para transicionar de sala
        if(!instance_exists(obj_transicao)) 
        {
            //se minha instancia não existe
            //então ele cria a minha instancia 
            var _transicao = instance_create_depth(0, 0, -1000, obj_transicao);
            _transicao.sala_destino = rm_arvore_habilidades;
            show_debug_message("Botao clicado -> destino: " + room_get_name(_transicao.sala_destino));
        }
    }
}


aplicar_upgrades_player();
timer_ataque = tempo_ataque; 