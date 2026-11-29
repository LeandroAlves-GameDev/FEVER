/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//rodando nosso efeito de mola
inicia_efeito_mola();

//Criando as variaveis do inimigo
vida = 30;
vida_max = 30;
//Dando uma velocidade para o inimigo 
vel = 2.5;
//criando uma variavel de raio 
raio = 32;

criando_sombra = noone;

//Criando o metodo de movimentos do inimigos
move_para_player = function()
{
    //verificando se o player existe na room 
    if(instance_exists(obj_player))
    {
        
        //calculando a distancia minha do player 
        var dist = point_distance(x, y, obj_player.x, obj_player.y)
        //rodando um novo if
        if(dist > raio)
        {
            //se dist for maior que raio
            //então eu calculo a direção minha do player 
            var dir = point_direction(x, y, obj_player.x, obj_player.y)
            var dir_x = lengthdir_x(vel, dir)
            //ele vai pegar a velocidade do inimigo e calcular a direção da onde ele deve ir 
            var dir_y = lengthdir_y(vel, dir)
            x += dir_x;
            y += dir_y;
        }
        lado = (obj_player.x > x) ? 1 : -1;
    }
}


//criando um metodo de tirar a vida do inimigo
tira_vida = function()
{
    if(vida <= 0)
    {
        var _ganho = 1;
        
        //criando um valor baixo pros pontos
        instance_exists(obj_controlador)
        {
            _ganho = obj_controlador.registrar_ganho(1, 1);
        }
        
        
        var txt_ganho = instance_create_layer(x - 16, y, "Detalhes", obj_texto_flutuante);
        txt_ganho.texto = "+" + string(_ganho) + " PTS";
        txt_ganho.cor = c_white;
        txt_ganho.tremor = 0.5;
        txt_ganho.pode_girar = true;
        if (instance_exists(oScreenshake)) 
        {
            oScreenshake.treme = max(oScreenshake.treme, 7);
        }
        if (instance_exists(criando_sombra)) instance_destroy(criando_sombra);
        //se minha vida for menor ou igual a zero
        //então eu destruo o inimigo
        instance_destroy();
    }
}


//desenhando o efeito de sombre
desenha_sombra = function()
{
    //chamando a sprite da sombra
    draw_sprite(spr_sombra, 1, x, y + 7)
}
