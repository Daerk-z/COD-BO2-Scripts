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
        level waittill("spawned_player", player);
        player thread zombies_hud();
    }
}

zombies_hud()
{
    self endon("disconnect");

    // 
    // HUD de zombies
    //

    zombies = create_simple_hud(self);  // el número de zombis
    zombies.horzAlign = "center";
    zombies.verAlign = "top";
    zombies.alignX = "center";
    zombies.alignY = "top";
    zombies.y = 360;
    zombies.x = -350;              
    zombies.foreground = 1;
    zombies.fontScale = 2;
    zombies.alpha = 1;
    zombies.color = (1, 0, 0);

    zombies_text = create_simple_hud(self); // el texto "Zombis"
    zombies_text.horzAlign = "center";
    zombies_text.verAlign = "top";
    zombies_text.alignX = "center";
    zombies_text.alignY = "top";
    zombies_text.y = 360;
    zombies_text.x = -390;
    zombies_text.foreground = 1;
    zombies_text.fontScale = 2;
    zombies_text.alpha = 1;
    zombies_text.color = (1, 1, 1);
    zombies_text setText("Zombis:");

    while(1)
    {
        // Obtiene número de zombis restantes
        z = 0;
        zombies_array = getAISpeciesArray("zombie");
        if (isDefined(zombies_array) && zombies_array.size > 0)
        {
            z = zombies_array.size;
        }

        // Muestra el contador
        zombies setText(z + ""); 

        wait 0.05;
    }
}