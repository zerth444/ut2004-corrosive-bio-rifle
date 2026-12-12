class CorrosiveGlob extends BioGlob;

simulated function Destroyed()
{
    if (!bNoFX && Level.NetMode != NM_DedicatedServer && EffectIsRelevant(Location,false))
        Spawn(class'CorrosiveVapor',,,Location,rot(16384,0,0));
    Super.Destroyed();
}

defaultproperties
{
    MyDamageType=class'CorrosiveDamage'
    RestTime=4.5
    DripTime=3.6
    LightHue=53
}
