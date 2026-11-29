#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Fires the TADS rangefinder along the gunner sight and holds the lased point for the M230 fire control.
        A return beyond the gun limit, or no return, keeps the previous range and shows a warning.

    Parameters:
        None

    Return value:
        True if the local player lased from an Apache gunner sight <BOOL>

    Example:
        call uksf_air_apache_fnc_fcsLase
*/
private _helicopter = objectParent player;
if !(_helicopter isKindOf QGVAR(base) && {gunner _helicopter isEqualTo player} && {cameraView isEqualTo "GUNNER"}) exitWith {false};

private _start = _helicopter modelToWorldVisualWorld (_helicopter selectionPosition "gunnerview");
private _bore = _helicopter weaponDirection QGVAR(m230);
private _end = _start vectorAdd (_bore vectorMultiply FCS_LASER_RANGE);
private _hits = lineIntersectsSurfaces [_start, _end, _helicopter, objNull, true, 1, "VIEW", "GEOM"];
if (_hits isEqualTo []) exitWith {
    GVAR(fcsLaseState) = ["NO RETURN", time];
    true
};

private _point = (_hits select 0) select 0;
private _range = _start vectorDistance _point;
if (_range > FCS_MAX_RANGE) exitWith {
    GVAR(fcsLaseState) = [format ["LIMIT %1", round _range], time];
    true
};

_helicopter setVariable [QGVAR(fcsPoint), _point, true];
_helicopter setVariable [QGVAR(fcsRange), _range, true];
_helicopter setVariable [QGVAR(fcsGunner), netId player, true];
GVAR(fcsLaseState) = ["", time];
true
