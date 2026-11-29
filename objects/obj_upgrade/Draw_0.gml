/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
//só vai rodar algo se eu estou ativo 
if(!ativo) exit;

//desenhando nosso objeto
draw_self();

//desenha_efeito_mola();

//draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, 1, 1)


//debugando o custo
var _txt = string("{0} {1}", custo, moedas)
draw_text(x, y + 60, _txt);

draw_text(x + 159, y + 90, global.pontos_ganho);