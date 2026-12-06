class CfgWeapons {
    class CUP_Vacannon_M230_veh;
    class GVAR(m230) : CUP_Vacannon_M230_veh {
        ballisticsComputer = 0;
        FCSMaxLeadSpeed = 0;
        class GunParticles {
            class FirstEffect {
                effectName = "MachineGun2";
                positionName = "machinegun";
                directionName = "machinegun_dir";
            };
            class EffectSmokeLeft {
                effectName = "MachineGun2";
                positionName = "usti hlavne";
                directionName = "gun_smoke_left";
            };
            class EffectSmokeRight {
                effectName = "MachineGun2";
                positionName = "usti hlavne";
                directionName = "gun_smoke_right";
            };
            class EffectCartridge {
                effectName = "MachineGunCartridge1";
                positionName = "gun_eject";
                directionName = "gun_eject_dir";
            };
        };
    };
};
