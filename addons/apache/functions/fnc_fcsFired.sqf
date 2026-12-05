#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Gives each M230 round the fire-control solution when the current gunner holds a lase.
        The lase sets range only. Rounds aim where the gunner's camera points, at the held lased range.
        When the gunner is not the local player in the gunner sight, rounds aim along the bore instead.
        Rounds are left unchanged when there is no lase, the lase belongs to another gunner, or the solution cannot reach the aim point.
        The solution compensates for the aircraft's own velocity, gravity and air drag. It also compensates for wind when ACE wind deflection moves vehicle rounds on this machine. Dispersion is applied after the solution.
        Runs on the firing machine, where the projectile is local. The lased range is network-synced so a remote owner resolves the same range.

    Parameters:
        0: Helicopter <OBJECT>
        1: Weapon <STRING>
        2: Muzzle <STRING> (unused)
        3: Mode <STRING> (unused)
        4: Ammo <STRING>
        5: Magazine <STRING> (unused)
        6: Projectile <OBJECT>

    Return value:
        Nothing

    Example:
        [_helicopter, "uksf_air_apache_m230", "", "", _ammo, "", _projectile] call uksf_air_apache_fnc_fcsFired
*/
params ["_helicopter", "_weapon", "", "", "_ammo", "", "_projectile"];

if (_weapon isNotEqualTo QGVAR(m230) || {isNull _projectile}) exitWith {};

private _gunner = gunner _helicopter;
private _range = _helicopter getVariable [QGVAR(fcsRange), 0];
if (_range <= 0 || {isNull _gunner} || {netId _gunner isNotEqualTo (_helicopter getVariable [QGVAR(fcsGunner), ""])}) exitWith {};

private _aimPoint = if (_gunner isEqualTo player && {cameraView isEqualTo "GUNNER"}) then {
    private _eye = AGLToASL positionCameraToWorld [0, 0, 0];
    _eye vectorAdd ((vectorNormalized ((AGLToASL positionCameraToWorld [0, 0, 1]) vectorDiff _eye)) vectorMultiply _range)
} else {
    (_helicopter modelToWorldVisualWorld (_helicopter selectionPosition "gunnerview")) vectorAdd ((_helicopter weaponDirection _weapon) vectorMultiply _range)
};

private _platformVelocity = velocity _helicopter;
private _speed = vectorMagnitude ((velocity _projectile) vectorDiff _platformVelocity);
private _origin = getPosASL _projectile;
private _friction = getNumber (configFile >> "CfgAmmo" >> _ammo >> "airFriction");
private _windDeflection = hasInterface
    && {missionNamespace getVariable ["ace_winddeflection_enabled", false]}
    && {missionNamespace getVariable ["ace_winddeflection_vehicleEnabled", false]};
private _wind = [[0, 0, 0], wind] select _windDeflection;
([_origin, _aimPoint, _speed, _platformVelocity, _friction, _wind] call FUNC(fcsSolve)) params ["_direction", "", "_reachable"];
if (!_reachable) exitWith {};

private _right = vectorNormalized (_direction vectorCrossProduct [0, 0, 1]);
private _up = _right vectorCrossProduct _direction;
_direction = vectorNormalized ((_direction vectorAdd (_right vectorMultiply (random [-FCS_DISPERSION, 0, FCS_DISPERSION]))) vectorAdd (_up vectorMultiply (random [-FCS_DISPERSION, 0, FCS_DISPERSION])));

_projectile setVectorDir _direction;
_projectile setVelocity ((_direction vectorMultiply _speed) vectorAdd _platformVelocity);
