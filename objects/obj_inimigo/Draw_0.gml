/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
desenha_sombra();

desenha_efeito_mola();


//draw_text(x, y - 24, string(vida));

if (vida < vida_max && vida > 0)
{
    var largura_barra = 24;
    var altura_barra  = 4;
    var distancia_cima = 18; // altura acima do centro do inimigo

    var porcentagem = clamp(vida / max(1, vida_max), 0, 1);

    var barra_x = x - (largura_barra / 2);
    var barra_y = y - distancia_cima;

    draw_set_color(c_dkgray);
    draw_rectangle(barra_x, barra_y, barra_x + largura_barra, barra_y + altura_barra, false);

   
    draw_set_color(c_red);
    draw_rectangle(barra_x, barra_y, barra_x + (largura_barra * porcentagem), barra_y + altura_barra, false);

    draw_set_color(c_white);
}

