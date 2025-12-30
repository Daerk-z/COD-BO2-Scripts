main()
{
    level thread onPlayerConnect();
}

onPlayerConnect()
{
    for(;;)
    {
        level waittill("connected", player);
        player thread giveRayGunOnSpawn();
    }
}

giveRayGunOnSpawn()
{
    for(;;)
    {
        self waittill("spawned_player");

        wait 0.5;
        wait 0.5;

        // Dar Ray Gun
        //self TakeAllWeapons();
        self GiveWeapon("ray_gun_upgraded_zm");
        self SwitchToWeapon("ray_gun_upgraded_zm");

        iprintln("Arma entregada al spawn.");
    }
}
