#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Gives each M230 round the fire-control solution when the current gunner holds a lase.
        While the bore stays within the tracking cone of the lased point and the point is within gun range, rounds aim at that fixed point, so turret slew lag in an orbit does not move the impact.
        Otherwise rounds aim along the bore at the held lased range.
        Rounds are left unchanged when there is no lase, the lase belongs to another gunner, or the solution cannot reach the aim point.
        The solution compensates for the aircraft's own velocity, gravity and air drag. Dispersion is applied after the solution.
        Runs on the firing machine, where the projectile is local. The lased point is network-synced so a headless-client or remote owner resolves the same solution.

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
private _lased = _helicopter getVariable [QGVAR(fcsPoint), []];
if (_lased isEqualTo [] || {isNull _gunner} || {netId _gunner isNotEqualTo (_helicopter getVariable [QGVAR(fcsGunner), ""])}) exitWith {};

private _sight = _helicopter modelToWorldVisualWorld (_helicopter selectionPosition "gunnerview");
private _bore = _helicopter weaponDirection _weapon;
private _toPoint = _lased vectorDiff _sight;
private _aimPoint = _sight vectorAdd (_bore vectorMultiply (_helicopter getVariable [QGVAR(fcsRange), 0]));
if (vectorMagnitude _toPoint <= FCS_MAX_RANGE && {(vectorNormalized _toPoint) vectorDotProduct _bore > FCS_TRACK_COS}) then {
    _aimPoint = _lased;
};

private _platformVelocity = velocity _helicopter;
private _speed = vectorMagnitude ((velocity _projectile) vectorDiff _platformVelocity);
private _origin = getPosASL _projectile;
private _friction = getNumber (configFile >> "CfgAmmo" >> _ammo >> "airFriction");
([_origin, _aimPoint, [0, 0, 0], _speed, _platformVelocity, _friction] call FUNC(fcsSolve)) params ["_direction", "", "_reachable"];
if (!_reachable) exitWith {};

private _right = vectorNormalized (_direction vectorCrossProduct [0, 0, 1]);
private _up = _right vectorCrossProduct _direction;
_direction = vectorNormalized ((_direction vectorAdd (_right vectorMultiply (random [-FCS_DISPERSION, 0, FCS_DISPERSION]))) vectorAdd (_up vectorMultiply (random [-FCS_DISPERSION, 0, FCS_DISPERSION])));

_projectile setVectorDir _direction;
_projectile setVelocity ((_direction vectorMultiply _speed) vectorAdd _platformVelocity);
