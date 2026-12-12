class CorrosiveGun extends BioRifle;

simulated event RenderOverlays(Canvas C)
{
    local coords Tip;
    local xEmitter Flash, Last;
    local int Mode;

    Super.RenderOverlays(C);
    if (Instigator == None || Abs(Hand) > 1)
        return;

    // The stock weapon has now evaluated the current first-person pose.
    Tip = GetBoneCoords('Bone_Flash');
    for (Mode=0; Mode<2; Mode++)
    {
        if (FireMode[Mode] == None)
            continue;
        Flash = FireMode[Mode].FlashEmitter;
        if (Flash == None || Flash == Last || Flash.Base == self)
            continue;
        Last = Flash;
        Flash.SetRotation(Rotation);
        // Move the center of the flash mesh just past the lip of the barrel.
        Flash.SetLocation(Tip.Origin + 7.0 * vector(Rotation));
        C.DrawActor(Flash, false, false, DisplayFOV);
    }
}

defaultproperties
{
    ItemName="Corrosive Bio-Rifle"
    Description="Acid strips triple armor and persists twice as long."
    PickupClass=class'CorrosivePickup'
    AttachmentClass=class'CorrosiveAttachment'
    Skins(0)=Texture'Corrosive2004.Art.CorrosiveBody'
    IconMaterial=Texture'Corrosive2004.Art.CorrosiveIcon'
    IconCoords=(X1=0,Y1=0,X2=62,Y2=48)
    FireModeClass(0)=class'CorrosiveFire'
    FireModeClass(1)=class'CorrosiveAlt'
}
