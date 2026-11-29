class GVAR(penetrator_hellfire) : ammo_Penetrator_Base {
    caliber = 80;
    warheadName = "TandemHEAT";
    hit = 7500;
};
class ACE_Hellfire_AGM114K : M_Scalpel_AT {
    hit = 450;
    submunitionAmmo = QGVAR(penetrator_hellfire);
    SoundSetExplosion[] = { "jsrs_2025_EXP_RAW_MISSILE_EXPLOSION_soundset", "jsrs_2025_EXP_RAW_TAIL_LARGE_ROCKET_soundset", "jsrs_2025_EXP_RAW_DEBRIS_MEDIUM_soundset" };
    model = "\rksla3\rksla3-cvwp\agm\rksl_agm114k_fired.p3d";
    proxyShape = "\rksla3\rksla3-cvwp\agm\rksl_agm114k_proxy.p3d";
    ace_rearm_dummy = QGVAR(ACE_Hellfire_AGM114);
    effectsMissileInit = "PylonBackEffects";
    class ace_missileguidance;
};

class ACE_Hellfire_AGM114K_drone : ACE_Hellfire_AGM114K {
    class ace_missileguidance : ace_missileguidance {
        enabled = 1;
        seekerAngle = 175;
    };
};
class ACE_Hellfire_AGM114N : ACE_Hellfire_AGM114K {
    hit = 50;
    indirectHit = 100;
    indirectHitRange = 6;
    submunitionAmmo = "";
    ace_frag_skip = 1;
    class ace_missileguidance;
};
class ACE_Hellfire_AGM114N_drone : ACE_Hellfire_AGM114N {
    class ace_missileguidance : ace_missileguidance {
        enabled = 1;
        seekerAngle = 175;
    };
};
class ACE_Hellfire_AGM114M : ACE_Hellfire_AGM114K {
    displayName = "AGM-114M";
    displayNameShort = "AGM-114M";
    description = "AGM-114M";
    descriptionShort = "AGM-114M";
    hit = 250;
    indirectHit = 160;
    indirectHitRange = 10;
    warheadName = "HE";
    submunitionAmmo = "";
    explosionEffects = "BombExplosion";
    ace_frag_charge = 3500;
    class ace_missileguidance : ace_missileguidance {
        enabled = 1;
    };
};
class ACE_Hellfire_AGM114M_drone : ACE_Hellfire_AGM114M {
    class ace_missileguidance : ace_missileguidance {
        enabled = 1;
        seekerAngle = 175;
    };
};
class ACE_Hellfire_AGM114L : ACE_Hellfire_AGM114K {
    model = "\rksla3\rksla3-cvwp\agm\rksl_agm114l_fired.p3d";
    proxyShape = "\rksla3\rksla3-cvwp\agm\rksl_agm114l_proxy.p3d";
    class ace_missileguidance : ace_missileguidance {
        enabled = 1;
        seekerMaxRange = 8000;
        defaultSeekerLockMode = "LOBL";
        seekerLockModes[] = { "LOBL" };
    };
};
class ACE_Hellfire_AGM114R9X : ACE_Hellfire_AGM114K {
    displayName = "AGM-114R9X";
    displayNameShort = "AGM-114R9X";
    description = "AGM-114R9X";
    descriptionShort = "AGM-114R9X";
    model = "\rksla3\rksla3-cvwp\agm\rksl_agm114r9x_fired.p3d";
    proxyShape = "\rksla3\rksla3-cvwp\agm\rksl_agm114r9x_proxy.p3d";
    hit = 175;
    indirectHit = 2;
    indirectHitRange = 1;
    warheadName = "";
    submunitionAmmo = "";
    explosionEffects = QGVAR(R9X_Impact);
    SoundSetExplosion[] = { "jsrs_2025_shell_blunt_hit_soundset" };
    class ace_missileguidance;
};
class ACE_Hellfire_AGM114R9X_drone : ACE_Hellfire_AGM114R9X {
    class ace_missileguidance : ace_missileguidance {
        enabled = 1;
        seekerAngle = 175;
    };
};
