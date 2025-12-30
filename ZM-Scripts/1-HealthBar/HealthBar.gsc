#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;

init()
{
    thread onConnect();
}

onConnect()
{
    for(;;)
    {
        // Cambiado de "connecting" a "spawned_player" que es el evento estándar para zombies
        level waittill("spawned_player", player);
        player thread health_hud();
    }
}

health_hud()
{
    self endon("disconnect");

    //
    // HUD de vida
    //

    health = create_simple_hud(self);  // El valor de la vida
    health.horzAlign = "center";
    health.verAlign = "top";
    health.alignX = "center";
    health.alignY = "top";
    health.y = 390;
    health.x = -360;
    health.foreground = 1;
    health.fontScale = 2;
    health.alpha = 1;
    health.color = (1, 0, 0);

    health_text = create_simple_hud(self); // El texto "Salud" 
    health_text.horzAlign = "center";   
    health_text.verAlign = "top";
    health_text.alignX = "center";
    health_text.alignY = "top";
    health_text.y = 390;
    health_text.x = -400;
    health_text.foreground = 1;
    health_text.fontScale = 2;
    health_text.alpha = 1;
    health_text.color = (1, 1, 1);
    health_text setText("Salud:");

    while(1)
    {
        h = int(self.health);

        //
        // Comprobaciones de color para los valores de vida:
        // 1) 50 o menos -> rojo
        // 2) exactamente 100 -> verde
        // 3) más de 100 -> celeste
        if (h <= 50)
        {
            health.color = (1, 0, 0);      // rojo
        }
        else if (h == 100)
        {
            health.color = (0, 1, 0);      // verde
        }
        else if (h > 100)
        {
            health.color = (0, 1, 1);      // celeste
        }
        else
        {
            health.color = (1, 1, 1);      // por defecto blanco
        }

        // Actualiza el texto de vida
        health setText(h + "");

        wait 0.05;
    }
}