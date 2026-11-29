/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

desenha_sombra();

draw_self();

//// Círculo do raio de ataque (ótimo para testar a área)
//draw_set_alpha(0.2);
//draw_circle(x, y, raio_ataque, false);
//draw_set_alpha(1);
//draw_circle(x, y, raio_ataque, true);
//
//// Barra de vida simples
//var _largura = 32;
//var _pct = clamp(vida / vida_max, 0, 1);
//draw_set_color(c_red);
//draw_rectangle(x - _largura / 2, y - 28, x + _largura / 2, y - 22, false);
//draw_set_color(c_lime);
//draw_rectangle(x - _largura / 2, y - 28, x - _largura / 2 + (_largura * _pct), y - 22, false);
//draw_set_color(c_white);

//desenhando nossa barra de vida
var porcentagem_vida = clamp(vida / max(1, vida_max), 0, 1);

//fazendo nossa barra de vida ficar no pé do jogador
var distancia_do_pe = 14;
var largura_barra = sprite_get_width(spr_barra_vida);
var altura_barra  = sprite_get_height(spr_barra_vida);

//centralizando a barra de vida
var barra_x = x - (largura_barra / 2);
var barra_y = y + distancia_do_pe;

//fazendo o fundo da barra de vida
draw_set_color(c_dkgray);
draw_rectangle(barra_x, barra_y, barra_x + largura_barra, barra_y + altura_barra, false);

//desenhando a barra de acordo com a porcentagem de vida 
if (porcentagem_vida > 0)
{
    draw_sprite_part_ext(
        spr_barra_vida, 0, 0, 0, largura_barra * porcentagem_vida, 
        altura_barra, barra_x, barra_y, 1, 1, c_white, 1 );
}

//fazendo a moldura da barra de vida
var largura_moldura = sprite_get_width(spr_moldura_vida);
var altura_moldura  = sprite_get_height(spr_moldura_vida);

var moldura_x = x - (largura_moldura / 2);
var moldura_y = barra_y + ((altura_barra - altura_moldura) / 2);

draw_sprite_ext(spr_moldura_vida, 0, moldura_x, moldura_y, 1, 1, 0, c_white, 1);

draw_set_color(c_white);

//if (instance_exists(obj_player))
//{
    //draw_text(16, 100, "Dano: " + string(obj_player.dano_ataque));
    //draw_text(16, 120, "Raio: " + string(obj_player.raio_ataque));
    //draw_text(16, 140, "Tempo Atq: " + string(obj_player.tempo_ataque));
    //draw_text(16, 160, "Risco: " + string(global.risco_perda) + " / " + string(global.max_risco));
    //draw_text(16, 180, "Pontos: " + string(global.pontos_ganho));
//}
