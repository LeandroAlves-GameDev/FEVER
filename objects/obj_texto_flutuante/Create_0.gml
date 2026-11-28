/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


//Criando nosso sistema de texto flutuante para nosso jogo
texto = "";
//por padrão a variavel texto recebe nada
cor = c_white;
//dando uma cor para o texto
vel_y = -1;
//dando a velocidade y da letra
alpha = 1;
tempo_vida = 60;

//criando um mini screenshake pro texto
tremor = 0;
tremor_x = 0;
tremor_y = 0;
//criando uma mini sistema de angulo
angulo = 0;
vel_angulo  = 0;
pode_girar = false;

//criando o metodo de atualização de texot
atualiza_texto = function()
{
    y += vel_y;
    tempo_vida--;
    
    //fazendo o meu alpha sumir aos poucos
    //ele vai dividir o tempo vida por 30, o minimo esperado e 0 e o maximo e 1
    alpha = clamp(tempo_vida / 30, 0, 1);
    
    tremor_x = 0;
    tremor_y = 0;
    //rodando um outro if para o screenshake
    if (tremor > 0)
    {
        //se tremor for maior que 0
        //então ele deixa um range de forma aleatoria
        tremor_x = random_range(-tremor, tremor);
        tremor_y = random_range(-tremor, tremor);
    }
    //se pode girar e vel angulo for igual igual a zero
    //e irandom for igual igual a 0
    if (pode_girar && vel_angulo == 0 && irandom(25) == 0)
    {
        //então ele vai escolher um angulo entre -.3 e .3
        vel_angulo = choose(-.3, .3);
    }
    //depois no final ele calculará o angulo += a velocidade do angulo
    angulo += vel_angulo;
    
    if (tempo_vida <= 0)
    {
        //se tempo vida for menor ou igual a zero
        instance_destroy();
        //então eu destruo objeto
    }
}

//Criando um metodo de desenhar o texto na tela
desenha_texto_tela = function()
{
    //chamando a fonte que será usada
    draw_set_font(fnt_texto);
    draw_set_alpha(alpha);
    //informando o alpha que será usado
    draw_set_color(cor);
    //informando a cor que será usada
    draw_set_halign(fa_center);
    //definindo onde ficará a posição horizontal do texto
    
    //desenhando o texto
    draw_text_transformed_colour(x + 1, y + 1, texto, 1, 1, angulo,c_black, c_black, c_black, c_black, 1);
    //informando que o texto receberá a cor black pois será usado como sombra
        
    //desenhando o texto mesmo
    draw_text_transformed_colour(x + tremor_x, y + tremor_y, texto, 1, 1, angulo, cor, cor, cor, cor, alpha);
    
    // Reseta configurações gráficas para não afetar outros objetos
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_font(-1);
}