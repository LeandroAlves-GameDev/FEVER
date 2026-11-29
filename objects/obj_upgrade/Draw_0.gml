/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
//só vai rodar algo se eu estou ativo 
if(!ativo) exit;


var _qtd = array_length(alvos);

if (_qtd > 0 && level > 0)
{
    for (var i = 0; i < _qtd; i++)
    {
        var _alvo = alvos[i];

        if (instance_exists(_alvo) && _alvo.ativo)
        {
            var _cor_linha = _alvo.level > 0 ? c_white : c_silver;
            draw_line_width_color(x, y, _alvo.x, _alvo.y, 2, _cor_linha, _cor_linha);
        }
    }
}
//desenhando nosso objeto
draw_self();

//desenha_efeito_mola();

//draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, 1, 1)
//
//
//var _variavel = variable_global_get(variavel);
//
////debugando o custo
//var _txt = string("{0} {1} \n{2}/{3}", custo, moedas, _variavel, max_level)
//draw_text(x, y + 60, _txt);
//
//draw_text(x + 159, y + 90, global.pontos_ganho);