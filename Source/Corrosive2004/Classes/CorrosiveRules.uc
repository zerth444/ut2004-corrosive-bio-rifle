class CorrosiveRules extends GameRules;

function int NetDamage(int OriginalDamage, int Damage, Pawn Injured, Pawn InstigatedBy,
    vector HitLocation, out vector Momentum, class<DamageType> DamageType)
{
    local xPawn P;
    local float Before;
    Damage = Super.NetDamage(OriginalDamage, Damage, Injured, InstigatedBy, HitLocation, Momentum, DamageType);
    if (DamageType != class'CorrosiveDamage' || Damage <= 0 || Injured == None)
        return Damage;

    // Apply normal absorption exactly once. Only armor pays the extra cost.
    Before = Injured.ShieldStrength;
    Damage = Injured.ShieldAbsorb(Damage);
    if (Before > Injured.ShieldStrength)
    {
        Injured.ShieldStrength = FMax(0, Injured.ShieldStrength - 2 * (Before - Injured.ShieldStrength));
        P = xPawn(Injured);
        if (P != None)
            P.SmallShieldStrength = FMin(P.SmallShieldStrength, P.ShieldStrength);
    }
    return Damage;
}

defaultproperties
{
    
}
