#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Shakes the camera for crew inside the Apache while the M230 fires, at a hundredth of the strength in the gunner optics where zoom magnifies it

    Parameters:
        0: Helicopter <OBJECT>
        1: Weapon <STRING>

    Return value:
        Nothing

    Example:
        [_helicopter, "uksf_air_apache_m230"] call uksf_air_apache_fnc_gunShake
*/
params ["_helicopter", "_weapon"];

if (_weapon isNotEqualTo QGVAR(m230)) exitWith {};
if (objectParent player isNotEqualTo _helicopter) exitWith {};

addCamShake [[1.5, 0.015] select (cameraView == "GUNNER"), 0.3, 25];
