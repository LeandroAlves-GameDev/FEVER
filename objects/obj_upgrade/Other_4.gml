/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (!variable_global_exists("upgrades")) global.upgrades = {};

var _nome_chave = string_replace(string(variavel), "global.", "");

// Se já existe um level salvo para esse upgrade, carrega ele
if (variable_struct_exists(global.upgrades, _nome_chave))
{
    level = global.upgrades[$ _nome_chave];

    if (level > 0)
    {
        ativo = true;

        // Reativa os próximos upgrades ligados a este
        var _qtd = array_length(alvos);
        for (var i = 0; i < _qtd; i++)
        {
            var _atual = alvos[i];
            if (instance_exists(_atual))
            {
                _atual.ativo = true;
            }
        }
    }
}