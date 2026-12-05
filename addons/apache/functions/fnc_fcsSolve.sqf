#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Finds the launch direction that puts a round on a fixed aim point.
        Simulates the round with gravity, air friction against the air moved by the wind, and the launch platform velocity using midpoint integration, then corrects the launch direction by the miss until it converges.
        An aim point closer than 10 m to the launch position is unreachable.

    Parameters:
        0: Launch position ASL <ARRAY>
        1: Aim point ASL <ARRAY>
        2: Muzzle speed relative to the platform <NUMBER>
        3: Platform velocity <ARRAY>
        4: Ammo air friction <NUMBER>
        5: Wind velocity <ARRAY> (default: [0, 0, 0])

    Return value:
        Launch direction, time of flight, and whether the round reaches the aim point <ARRAY>

    Example:
        [_origin, _aimPoint, 805, velocity _helicopter, -0.00036, wind] call uksf_air_apache_fnc_fcsSolve
*/
params ["_origin", "_aimPoint", "_speed", "_platformVelocity", "_friction", ["_wind", [0, 0, 0]]];

private _step = 0.08;
private _gravity = [0, 0, -9.8066 * _step];
private _halfGravity = _gravity vectorMultiply 0.5;
private _frictionStep = _friction * _step;
private _toTarget = _aimPoint vectorDiff _origin;
private _range = vectorMagnitude _toTarget;
private _axis = vectorNormalized _toTarget;
if (_range < 10) exitWith {[_axis, 0, false]};
private _aim = _aimPoint;
private _timeOfFlight = 0;
private _reachable = false;

for "_i" from 1 to 4 do {
    private _position = _origin;
    private _previous = _origin;
    private _velocity = ((vectorNormalized (_aim vectorDiff _origin)) vectorMultiply _speed) vectorAdd _platformVelocity;
    private _time = 0;
    private _travel = 0;
    _reachable = false;
    while {_time < 10} do {
        _previous = _position;
        private _air = _velocity vectorDiff _wind;
        private _mid = (_velocity vectorAdd (_air vectorMultiply (0.5 * _frictionStep * vectorMagnitude _air))) vectorAdd _halfGravity;
        private _midAir = _mid vectorDiff _wind;
        private _next = (_velocity vectorAdd (_midAir vectorMultiply (_frictionStep * vectorMagnitude _midAir))) vectorAdd _gravity;
        private _delta = (_velocity vectorAdd _next) vectorMultiply (0.5 * _step);
        _velocity = _next;
        _position = _position vectorAdd _delta;
        _time = _time + _step;
        _travel = _travel + (_delta vectorDotProduct _axis);
        if (_travel >= _range) exitWith {_reachable = true};
    };
    if (!_reachable) exitWith {};
    private _overshoot = (((_travel - _range) / ((_position vectorDiff _previous) vectorDotProduct _axis)) max 0) min 1;
    _position = _position vectorDiff ((_position vectorDiff _previous) vectorMultiply _overshoot);
    _timeOfFlight = _time - _step * _overshoot;
    private _miss = _aimPoint vectorDiff _position;
    _aim = _aim vectorAdd _miss;
    if (vectorMagnitude _miss < 0.05) exitWith {};
};

[vectorNormalized (_aim vectorDiff _origin), _timeOfFlight, _reachable]
