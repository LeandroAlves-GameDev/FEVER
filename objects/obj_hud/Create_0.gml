/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (instance_number(obj_hud) > 1)
{
    instance_destroy();
    exit;
}

desenha_pontos_hud = function()
{
    var _escala = 3;
    var _x = 32;
    var _y = 40;
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_sprite_ext(spr_moldura_pontos, 0, _x, _y, _escala, _escala, 0, c_white, 1);
    var _larg_moldura = sprite_get_width(spr_moldura_pontos) * _escala;
    var _alt_moldura  = sprite_get_height(spr_moldura_pontos) * _escala;
    draw_set_halign(fa_center);
    
    draw_set_font(fnt_texto_hud)
    draw_text(_x + (_larg_moldura / 2) + 20, _y + (_alt_moldura / 2) - 10, string(global.pontos_ganho));
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1)
}

desenha_risco_hud = function()
{
    var _escala = 2;
    var _x = 20;
    var _y = 65;

    var _risco_atual = global.risco_perda;
    var _risco_max   = max(1, global.max_risco);
    var _porcentagem = clamp(_risco_atual / _risco_max, 0, 1);

    var _larg_barra = sprite_get_width(spr_barra_risco) * _escala;
    var _alt_barra  = sprite_get_height(spr_barra_risco) * _escala;

    draw_set_color(c_white);
    if (_porcentagem > 0)
    {
        draw_sprite_ext(spr_barra_risco, 0, _x + 6, _y + 6, _escala * _porcentagem, _escala, 0, c_white, 1);
    }

    // Moldura por cima da barra
    draw_sprite_ext(spr_moldura_risco, 0, _x, _y, _escala, _escala, 0, c_white, 1);

    // Texto com o valor atual e máximo ao lado
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_font(fnt_texto_hud)
    draw_text(_x + sprite_get_width(spr_moldura_risco) * _escala + 15, _y + (_alt_barra / 2) + 5,
    "Risco: " + string(_risco_atual) + " / " + string(_risco_max));

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1)
}
