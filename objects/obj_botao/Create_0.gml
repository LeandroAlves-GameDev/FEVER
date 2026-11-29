/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//rodando minha função de mola
inicia_efeito_mola();


//Criando nosso menu do jogo
//criando as variaveis do jogo
indice = 0;
//essa variavel vai guardar o indice que estamos no momento



//Criando o metodo que faz o menu funcionar
funciona_menu = function()
{
    //verificando se o botão está acima
    var _mouse_acima = position_meeting(mouse_x, mouse_y, id);
    //o jogo funcionará no clique do mouse
    var _click_mouse = mouse_check_button_pressed(mb_left);
    
    //se meu mouse está acima do botão e foi cliquei 
    if(_mouse_acima)
    {
        efeito_mola(1.1, 1.1);
        //se o mouse está acima então o efeito mola e aplicado 
    }
    if(_mouse_acima && _click_mouse)
    {
        //então ele roda o switch
        switch (texto) 
        {
            //se cliquei no botão "Jogar"
            case "Jogar":
            {
                //rodando nosso if para transicionar de sala
                if(!instance_exists(obj_transicao))
                {
                    //se minha instancia não existe
                    //então ele cria a minha instancia 
                    var _transicao = instance_create_depth(0, 0, -1000, obj_transicao);
                    _transicao.sala_destino = rm_jogo;
                    show_debug_message("Botao clicado -> destino: " + room_get_name(_transicao.sala_destino));
                }
            }
            break;
            //se cliquei no botão "Jogar"
            case "Voltar":
            {
                //rodando nosso if para transicionar de sala
                if(!instance_exists(obj_transicao))
                {
                    //se minha instancia não existe
                    //então ele cria a minha instancia 
                    var _transicao = instance_create_depth(0, 0, -1000, obj_transicao);
                    _transicao.sala_destino = rm_jogo;
                    show_debug_message("Botao clicado -> destino: " + room_get_name(_transicao.sala_destino));
                }
            }
            break;
            //se eu cliquei em sair 
            case "Sair":
            {
                //então ele encerra o jogo
                game_end();
            }    	
        }
    }
}


//Criando nosso metodo de desenhar o menu do jogo
desenha_menu = function()
{
    
    //alinhando o texto e centro do texto
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    //informando a fonte que será usada para o texto
    draw_set_font(fnt_menu)
    
   
    //desenhando nosso botão dentro do for 
    draw_sprite_ext(spr_botao, image_index, x, y, 1, 1, 0, c_white, 1);
        
    //desenhando o texto do jogo
    draw_text_colour(x + 1, y + 1, texto, c_black, c_black, c_black, c_black, 1);
    //informando que o texto receberá a cor black pois será usado como sombra
        
    //desenhando o texto mesmo
    draw_text_colour(x, y, texto, c_white, c_white, c_white, c_white, 1);
    
    //resetando as variaveis do texto
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1)
}