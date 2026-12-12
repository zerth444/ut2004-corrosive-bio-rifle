class CorrosiveAlt extends BioChargedFire;

// Draw both flash emitters after the weapon pose is updated.
function DrawMuzzleFlash(Canvas C) {}

function projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local BioGlob Glob;

    GotoState('');

    if (GoopLoad == 0) return None;

    Glob = Weapon.Spawn(class'CorrosiveGlob',,, Start, Dir);
    if ( Glob != None )
    {
		Glob.Damage *= DamageAtten;
		Glob.SetGoopLevel(GoopLoad);
		Glob.AdjustSpeed();
    }
    GoopLoad = 0;
    if ( Weapon.AmmoAmount(ThisModeNum) <= 0 )
        Weapon.OutOfAmmo();
    return Glob;
}

defaultproperties
{
    AmmoClass=class'CorrosiveAmmo'
    ProjectileClass=class'CorrosiveGlob'
}
