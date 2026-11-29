// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações


//Criando nossas variaveis de pontos para comprar habilidades
global.pontos_ganho = 0;
global.risco_perda  = 0;
global.max_risco    = 5;

//Criando nossa estrutura de dados
global.upgrades = 
{
    pulso_inicial: 0,
    pulso_pesado: 0,
    onda_instavel: 0,
    surto_febril: 0,
    impacto_estreito: 0,
    coleta_arriscada: 0,
    ganho_febril: 0,
    cobica_curta: 0,
    tudo_ou_nada: 0,
    dreno_fraco: 0,
    margem_densa: 0,
    freio_lento: 0,
    corte_de_ganho: 0
    
}


function aplicar_upgrades_player()
{
    var _player = instance_exists(obj_player);

    if (global.upgrades.pulso_inicial == 1)
    {
        if (_player) obj_player.dano_ataque += 1;
        global.risco_perda += 1;
    }

    if (global.upgrades.pulso_pesado == 1)
    {
        if (_player)
        {
            obj_player.dano_ataque += 1;
            obj_player.tempo_ataque += 2;
        }
        global.risco_perda += 1;
    }

    if (global.upgrades.onda_instavel == 1)
    {
        if (_player) obj_player.raio_ataque += 6;
        global.risco_perda += 1;
    }

    if (global.upgrades.surto_febril == 1)
    {
        if (_player) obj_player.tempo_ataque = max(4, obj_player.tempo_ataque - 2);
        global.risco_perda += 2;
    }

    if (global.upgrades.impacto_estreito == 1)
    {
        if (_player) obj_player.dano_ataque += 1;
        global.max_risco = max(12, global.max_risco - 3);
        global.risco_perda += 1;
    }

    if (global.upgrades.coleta_arriscada == 1)
    {
        global.risco_perda += 1;
    }

    if (global.upgrades.ganho_febril == 1)
    {
        global.risco_perda += 2;
    }

    if (global.upgrades.cobica_curta == 1)
    {
        global.max_risco = max(12, global.max_risco - 3);
        global.risco_perda += 1;
    }

    if (global.upgrades.tudo_ou_nada == 1)
    {
        global.risco_perda += 3;
    }

    if (global.upgrades.dreno_fraco == 1)
    {
        global.risco_perda = max(0, global.risco_perda - 4);
        if (_player) obj_player.dano_ataque = max(1, obj_player.dano_ataque - 1);
    }

    if (global.upgrades.margem_densa == 1)
    {
        global.max_risco += 4;
        global.risco_perda = max(0, global.risco_perda - 2);
        if (_player) obj_player.raio_ataque = max(16, obj_player.raio_ataque - 4);
    }

    if (global.upgrades.freio_lento == 1)
    {
        global.risco_perda = max(0, global.risco_perda - 4);
        if (_player) obj_player.tempo_ataque += 1;
    }

    if (global.upgrades.corte_de_ganho == 1)
    {
        global.risco_perda = max(0, global.risco_perda - 5);
    }

    global.risco_perda = clamp(global.risco_perda, 0, global.max_risco);
}



