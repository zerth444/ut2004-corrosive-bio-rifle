class CorrosiveMutator extends Mutator;

function PreBeginPlay()
{
    Super.PreBeginPlay();
    Level.Game.AddGameModifier(Spawn(class'CorrosiveRules'));
    if (Level.NetMode != NM_Standalone)
        AddToPackageMap();
}

function string GetInventoryClassOverride(string InventoryClassName)
{
    InventoryClassName = Super.GetInventoryClassOverride(InventoryClassName);
    if (InventoryClassName ~= "XWeapons.BioRifle")
        return "Corrosive2004.CorrosiveGun";
    if (InventoryClassName ~= "XWeapons.BioAmmo")
        return "Corrosive2004.CorrosiveAmmo";
    return InventoryClassName;
}

function class<Weapon> GetDefaultWeapon()
{
    local class<Weapon> Result;

    Result = Super.GetDefaultWeapon();
    if (Result == class'BioRifle')
        return class'CorrosiveGun';
    return Result;
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
    local xWeaponBase WeaponBase;
    local WeaponLocker Locker;
    local int Index;

    WeaponBase = xWeaponBase(Other);
    if (WeaponBase != None && WeaponBase.WeaponType == class'BioRifle')
        WeaponBase.WeaponType = class'CorrosiveGun';

    Locker = WeaponLocker(Other);
    if (Locker != None)
        for (Index = 0; Index < Locker.Weapons.Length; Index++)
            if (Locker.Weapons[Index].WeaponClass == class'BioRifle')
                Locker.Weapons[Index].WeaponClass = class'CorrosiveGun';

    if (Other.Class == class'BioRiflePickup')
        return !ReplaceWith(Other, "Corrosive2004.CorrosivePickup");
    if (Other.Class == class'BioAmmoPickup' && ReplaceAmmo(BioAmmoPickup(Other)))
        return false;
    return Super.CheckReplacement(Other, bSuperRelevant);
}

function bool ReplaceAmmo(BioAmmoPickup Original)
{
    local CorrosiveAmmoPickup Replacement;

    Replacement = Spawn(class'CorrosiveAmmoPickup', Original.Owner, Original.Tag,
        Original.Location, Original.Rotation);
    if (Replacement == None)
        return false;
    Replacement.AmmoAmount = Original.AmmoAmount;
    Replacement.RespawnTime = Original.RespawnTime;
    Replacement.Event = Original.Event;
    if (Original.MyMarker != None)
    {
        Replacement.MyMarker = Original.MyMarker;
        Replacement.MyMarker.MarkedItem = Replacement;
        Original.MyMarker = None;
    }
    return true;
}

defaultproperties
{
    FriendlyName="Corrosive Bio-Rifle"
    Description="Acid strips triple armor and persists twice as long."
    GroupName="CorrosiveGun"
}
