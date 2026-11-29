#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Gives each M230 round the fire-control solution for the point under the sight.
        Range comes from the last lase, measured from the sight to the lased point, else the default range.
        Lead comes from the bore track rate with own motion removed. Dispersion is applied after the solution.
        Runs on every machine so remote machines draw the same trajectory.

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

private _platformVelocity = velocity _helicopter;
private _speed = vectorMagnitude ((velocity _projectile) vectorDiff _platformVelocity);
private _origin = getPosASL _projectile;
private _bore = _helicopter weaponDirection _weapon;
private _rate = [_helicopter] call FUNC(fcsTrackRate);

private _sight = _helicopter modelToWorldVisualWorld (_helicopter selectionPosition "gunnerview");
private _lased = _helicopter getVariable [QGVAR(fcsPoint), []];
private _range = [FCS_DEFAULT_RANGE, _sight vectorDistance _lased] select (_lased isNotEqualTo []);
private _aimPoint = _sight vectorAdd (_bore vectorMultiply _range);

private _targetVelocity = ((_rate vectorMultiply _range) vectorAdd _platformVelocity) vectorDiff (_bore vectorMultiply (_platformVelocity vectorDotProduct _bore));
private _targetSpeed = vectorMagnitude _targetVelocity;
_targetVelocity = switch (true) do {
    case (_targetSpeed < FCS_LEAD_DEADBAND): {[0, 0, 0]};
    case (_targetSpeed > FCS_MAX_LEAD_SPEED): {_targetVelocity vectorMultiply (FCS_MAX_LEAD_SPEED / _targetSpeed)};
    default {_targetVelocity};
};

private _friction = getNumber (configFile >> "CfgAmmo" >> _ammo >> "airFriction");
([_origin, _aimPoint, _targetVelocity, _speed, _platformVelocity, _friction] call FUNC(fcsSolve)) params ["_direction"];

private _right = vectorNormalized (_direction vectorCrossProduct [0, 0, 1]);
private _up = _right vectorCrossProduct _direction;
_direction = vectorNormalized ((_direction vectorAdd (_right vectorMultiply (random [-FCS_DISPERSION, 0, FCS_DISPERSION]))) vectorAdd (_up vectorMultiply (random [-FCS_DISPERSION, 0, FCS_DISPERSION])));

_projectile setVectorDir _direction;
_projectile setVelocity ((_direction vectorMultiply _speed) vectorAdd _platformVelocity);
