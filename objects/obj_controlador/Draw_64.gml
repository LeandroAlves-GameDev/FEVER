/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
draw_text(16, 16, "Ganho: " + string(global.pontos_ganho));
draw_text(16, 36, "Risco (Perda): " + string(risco_perda) + " / " + string(max_risco));

if (risco_perda >= max_risco)
{
    draw_text(16, 64, "COLAPSO! Voce ganhou demais e perdeu o controle.");
}