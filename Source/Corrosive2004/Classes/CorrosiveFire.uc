class CorrosiveFire extends BioFire;

// Draw both flash emitters after the weapon pose is updated.
function DrawMuzzleFlash(Canvas C) {}

defaultproperties
{
    AmmoClass=class'CorrosiveAmmo'
    ProjectileClass=class'CorrosiveGlob'
}
