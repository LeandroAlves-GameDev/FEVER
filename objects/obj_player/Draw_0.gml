/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

desenha_sombra();

draw_self();

// Círculo do raio de ataque (ótimo para testar a área)
draw_set_alpha(0.2);
draw_circle(x, y, raio_ataque, false);
draw_set_alpha(1);
draw_circle(x, y, raio_ataque, true);

// Barra de vida simples
var _largura = 32;
var _pct = clamp(vida / vida_max, 0, 1);
draw_set_color(c_red);
draw_rectangle(x - _largura / 2, y - 28, x + _largura / 2, y - 22, false);
draw_set_color(c_lime);
draw_rectangle(x - _largura / 2, y - 28, x - _largura / 2 + (_largura * _pct), y - 22, false);
draw_set_color(c_white);



if (instance_exists(obj_player))
{
    draw_text(16, 100, "Dano: " + string(obj_player.dano_ataque));
    draw_text(16, 120, "Raio: " + string(obj_player.raio_ataque));
    draw_text(16, 140, "Tempo Atq: " + string(obj_player.tempo_ataque));
    draw_text(16, 160, "Risco: " + string(global.risco_perda) + " / " + string(global.max_risco));
    draw_text(16, 180, "Pontos: " + string(global.pontos_ganho));
}
