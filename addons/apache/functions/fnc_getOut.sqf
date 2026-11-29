#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Handles crew getting out — stops damage PFH, clears cooldowns, and clears the M230 fire-control lase when the gunner leaves

    Parameters:
        0: Helicopter <OBJECT>
        1: Role <STRING>
        2: Unit <OBJECT>

    Return value:
        Nothing

    Example:
        [_helicopter, _role, _unit] call uksf_air_apache_fnc_getOut
*/
params ["_helicopter", "_role", "_unit"];

if (_unit isNotEqualTo player) exitWith {};
if (_role isNotEqualTo "driver" && {_role isNotEqualTo "gunner"}) exitWith {};

if (_role isEqualTo "driver" && {GVAR(damageHandlerPFHID) isNotEqualTo -1}) then {
    [GVAR(damageHandlerPFHID)] call CBA_fnc_removePerFrameHandler;
    GVAR(damageHandlerPFHID) = -1;
};

GVAR(cooldowns) = createHashMap;

if (_role isEqualTo "gunner") then {
    _helicopter setVariable [QGVAR(fcsPoint), nil, true];
    _helicopter setVariable [QGVAR(fcsRange), nil, true];
    _helicopter setVariable [QGVAR(fcsGunner), nil, true];
};
