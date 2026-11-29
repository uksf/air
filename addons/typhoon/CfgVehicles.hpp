class DefaultVehicleSystemsDisplayManagerLeft;
class DefaultVehicleSystemsDisplayManagerRight;
class CfgVehicles {
    class Plane_Base_F;
    class Plane_Fighter_03_base_F : Plane_Base_F {
        class Components;
        class Wheels {
            class Wheel_1;
            class Wheel_2;
            class Wheel_3;
        };
    };
    class EAWS_EF2000 : Plane_Fighter_03_base_F {
        scopeCurator = 0;
        class AnimationSources {
            class hook {
                source = "user";
                animPeriod = 0.01;
                initPhase = 1;
            };
        };
        class EventHandlers;
        class HitPoints {
            class HitHull;
        };
        class Reflectors {
            class Left;
            class Right;
        };
        class MFD {
            delete HUD;
            class MFD_LH;
            class MFD_RH;
        };
        class pilotCamera;
    };
    class GVAR(base) : EAWS_EF2000 {
        scope = 1;
        scopeCurator = 0;
        author = QUOTE(UKSF);
        displayName = "Typhoon FGR4";
        side = 1;
        faction = "CUP_B_GB";
        crew = "UKSF_B_Pilot_617";
        typicalCargo[] = { "UKSF_B_Pilot_617" };
        FUEL(6215,80);
        unitInfoType = "RscUnitInfoAirPlaneNoSpeed";
        unitInfoTypeLite = "RscUnitInfoAirPlaneNoSpeed";
        driverWeaponsInfoType = "RscOptics_CAS_01_TGP";
        armor = 60;
        threat[] = { 0.1, 1, 1 };
        camouflage = 20;
        audible = 25;
        radarTargetSize = 0.7;
        visualTargetSize = 0.8;
        irTargetSize = 0.9;
        showAllTargets = 2;
        countermeasureActivationRadius = 32000;
        EGVAR(common,parkHold)[] = {6, 0.02, 2, 0};
        simulation = "airplaneX";
#include "vehicle\Flight.hpp"
#include "vehicle\Wheels.hpp"
#include "vehicle\HitPoints.hpp"

        hiddenSelections[] = {
            "camo1", "camo_lower", "camo_pilot", "misc_parts", "pylons", "camo2", "burner_fire_1_left", "burner_fire_1_right",
            "rwr_LL", "rwr_LR", "rwr_UL", "rwr_UR", "rwr_U", "rwr_D", "rwr_L", "rwr_R",
            "rwr_1oclock", "rwr_2oclock", "rwr_3oclock", "rwr_4oclock", "rwr_5oclock", "rwr_6oclock",
            "rwr_7oclock", "rwr_8oclock", "rwr_9oclock", "rwr_10oclock", "rwr_11oclock", "rwr_12oclock",
            "rwr_00", "rwr_45", "rwr_90", "rwr_120", "rwr_180", "rwr_225", "rwr_270", "rwr_315", "rwr_CLOSE",
            "name"
        };

        weapons[] = { "CUP_weapon_mastersafe", "EAWS_BK27", "Laserdesignator_pilotCamera", "UK3CB_BAF_CMFlareLauncher" };
        magazines[] = { "EAWS_150Rnd_BK27", "Laserbatteries", "240Rnd_CMFlare_Chaff_Magazine" };
        memoryPointCM[] = { "flare_launcher1", "flare_launcher2" };
        memoryPointCMDir[] = { "flare_launcher1_dir", "flare_launcher2_dir" };

        disableInventory = 0;
        supplyRadius = 4;
        maximumLoad = 200;
        transportMaxBackpacks = 1;
        class TransportItems {};
        class TransportMagazines {};
        class TransportWeapons {};

        soundSetSonicBoom[] = { "Plane_Fighter_SonicBoom_SoundSet" };
        soundEngineOnInt[] = { "A3\Sounds_F_Jets\vehicles\air\Plane_Fighter_04\I_Plane_Fighter_04_engine_start_int", 1, 1 };
        soundEngineOnExt[] = { "A3\Sounds_F_Jets\vehicles\air\Plane_Fighter_04\I_Plane_Fighter_04_engine_start_ext", 1.75, 1, 300 };
        soundEngineOffInt[] = { "A3\Sounds_F_Jets\vehicles\air\Plane_Fighter_04\I_Plane_Fighter_04_engine_shut_int", 1, 1 };
        soundEngineOffExt[] = { "A3\Sounds_F_Jets\vehicles\air\Plane_Fighter_04\I_Plane_Fighter_04_engine_shut_ext", 1.75, 1, 300 };
        soundLocked[] = { "A3\Sounds_F_Jets\vehicles\air\Shared\FX_Plane_Jet_lockedOn1", 1, 1 };
        soundIncommingMissile[] = { "A3\Sounds_F_Jets\vehicles\air\Shared\FX_Plane_Jet_lockedon2", 1, 1.5 };
        class Sounds {
            soundSets[] = {
                "Plane_Fighter_04_EngineLowExt_SoundSet",
                QGVAR(HowlExt_SoundSet),
                QGVAR(BurnerExt_SoundSet),
                QGVAR(RoarExt_SoundSet),
                "Plane_Fighter_04_WindNoiseExt_SoundSet",
                "Plane_Fighter_04_EngineExt_Dist_Front_SoundSet",
                "Plane_Fighter_04_EngineExt_Middle_SoundSet",
                QGVAR(RumbleDist_SoundSet),
                QGVAR(HowlDist_SoundSet),
                "Plane_Fighter_04_EngineLowInt_SoundSet",
                QGVAR(HowlInt_SoundSet),
                QGVAR(BurnerInt_SoundSet),
                QGVAR(RoarInt_SoundSet),
                "Plane_Fighter_04_WindNoiseInt_SoundSet",
                "Plane_Fighter_04_VelocityInt_SoundSet"
            };
        };

        class AnimationSources : AnimationSources {
#include "vehicle\Nozzles.hpp"
            class afterburner_stretch {
                source = "user";
                animPeriod = 1e-30;
                initPhase = 0;
            };
        };

        class EventHandlers : EventHandlers {
            init = "";
            engine = "";
            fired = "";
            getOut = "";
            incomingMissile = "";
            landedTouchDown = "";
        };

        driverCanEject = 0;
        class UserActions {
            class Typhoon_Eject {
                priority = 999;
                shortcut = "Eject";
                displayName = "Eject";
                condition = "player in this && {speed this > 1}";
                statement = "[this] spawn bis_fnc_planeEjection";
                position = "pilotcontrol";
                radius = 10;
                onlyforplayer = 1;
                showWindow = 0;
                hideOnUse = 1;
            };
            class Typhoon_FormationLightsOn {
                priority = 1;
                displayName = "Formation lights on";
                condition = "player == driver this && {this animationPhase 'night_marker' > 0.5}";
                statement = "this animate ['night_marker', 0, true]; this animate ['night_marker_off', 1, true]";
                position = "pilotcontrol";
                radius = 10;
                onlyforplayer = 1;
                showWindow = 0;
                hideOnUse = 1;
            };
            class Typhoon_FormationLightsOff: Typhoon_FormationLightsOn {
                displayName = "Formation lights off";
                condition = "player == driver this && {this animationPhase 'night_marker' < 0.5}";
                statement = "this animate ['night_marker', 1, true]; this animate ['night_marker_off', 0, true]";
            };
        };
        class EjectionSystem {
            EjectionSeatEnabled = 1;
            EjectionDual = 0;
            EjectionSeatClass = "B_Ejection_Seat_Plane_Fighter_01_F";
            CanopyClass = "";
            canopyExplodes = 1;
            CanopyHideAnim = "";
            CanopyPos = "";
            EjectionSeatHideAnim = "ejectionSeat";
            EjectionSeatRailAnim = "ejectionSeat";
            EjectionSeatPos = "pos_eject";
            EjectionSoundExt = "Plane_Fighter_01_ejection_ext_sound";
            EjectionSoundInt = "Plane_Fighter_01_ejection_in_sound";
            EjectionSeatForce = 50;
            CanopyForce = 30;
            EjectionParachute = "NonSteerable_Parachute_F";
        };

#include "vehicle\Systems.hpp"

        class Components : Components {
#include "vehicle\Pylons.hpp"
#include "vehicle\Sensors.hpp"
#include "vehicle\Displays.hpp"
        };
    };
    class GVAR(raf) : GVAR(base) {
        scope = 2;
        scopeCurator = 2;
        hiddenSelectionsTextures[] = {
            QPATHTOF(data\camo_upper_co.paa),
            QPATHTOF(data\camo_lower_co.paa),
            QPATHTOF(data\camo_pilot_co.paa),
            QPATHTOF(data\camo_upper_co.paa),
            QPATHTOF(data\camo_upper_co.paa),
            "",
            "\EAWS_EF2000\data\su35_engine_empty_ca.paa",
            "\EAWS_EF2000\data\su35_engine_empty_ca.paa"
        };
        hiddenSelectionsMaterials[] = {
            QPATHTOF(data\camo_upper.rvmat),
            QPATHTOF(data\camo_lower.rvmat),
            QPATHTOF(data\camo_pilot.rvmat),
            QPATHTOF(data\camo_upper.rvmat),
            QPATHTOF(data\camo_upper.rvmat)
        };
    };

#include "vehicle\Hidden.hpp"
};
