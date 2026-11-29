#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {
            QGVAR(aac)
        };
        weapons[] = {
            QGVAR(m230)
        };
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "uksf_air_weapons"
        };
        author = QUOTE(UKSF);
        authors[] = { "Beswick.T" };
        url = URL;
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
#include "CfgMoves.hpp"
#include "CfgRscTitles.hpp"
#include "CfgSounds.hpp"
#include "CfgSoundSets.hpp"
#include "CfgVehicles.hpp"
#include "CfgWeapons.hpp"
