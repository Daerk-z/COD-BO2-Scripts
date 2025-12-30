#include common_scripts\utility;
#include maps\mp\_utility;

main()
{
    level thread onPlayerConnect();
}

onPlayerConnect()
{
    for(;;)
    {
        level waittill("connected", player);
        player thread giveMoneyOnSpawn();
    }
}

giveMoneyOnSpawn()
{
    for(;;)
    {
        self waittill("spawned_player");

        // Espera breve para asegurar inicialización completa
        wait 0.5;

        // Asignar 50,000 puntos
        self.score = 100000;

        iprintln("Puntos iniciales: 50000");
    }
}
