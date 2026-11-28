/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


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