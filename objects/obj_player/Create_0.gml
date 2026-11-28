/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor



//Criando o sistema de vida do player
vida = 50;
vida_max = 50;


//criando variaveis para nosso ataque
raio_ataque = 96;  
//essa e a distancia do ataque
dano_ataque = 10;      
//esse e o dano do ataque
tempo_ataque = 45;    
//criando a variavel de tempo para o ataque
timer_ataque = tempo_ataque; 


//rodando nosso metodo de perder vida
perde_vida = function()
{
    vida -= 0.08;
    //perdendo nossa vida
    //rodando o if que tira a vida
    if(vida <= 0)
    {
        instance_destroy();
        exit;
    }
}

//criando um metodo de timer
timer_de_ataque = function()
{
    timer_ataque--;
    //perdendo nosso timer
    if (timer_ataque <= 0)
    {
        //se meu timer for menor ou igual a zero
        timer_ataque = tempo_ataque;
        //então timer_ataque passa a ser o tempo_ataque
        
        //aplicando o dano no inimigo 
        with (obj_inimigo)
        {
            //informando a distancia pro dano ser aplicado 
            if (point_distance(x, y, other.x, other.y) <= other.raio_ataque)
            {
                if (instance_exists(oScreenshake))
                {
                    oScreenshake.treme = max(oScreenshake.treme, 4);
                }
                efeito_mola(1.35, 0.65);
                vida -= other.dano_ataque;
            }
        }
    }
}