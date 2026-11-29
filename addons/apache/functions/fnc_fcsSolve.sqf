#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Finds the launch direction that puts a round on a moving aim point.
        Simulates the round with gravity, air friction and the launch platform velocity, then corrects the aim by the miss.
        The aim point is advanced by the target velocity over each time of flight.

    Parameters:
        0: Launch position ASL <ARRAY>
        1: Aim point ASL <ARRAY>
        2: Target velocity <ARRAY>
        3: Muzzle speed relative to the platform <NUMBER>
        4: Platform velocity <ARRAY>
        5: Ammo air friction <NUMBER>

    Return value:
        Launch direction, time of flight, and whether the round reaches the aim point <ARRAY>

    Example:
        [_origin, _aimPoint, [0, 0, 0], 805, velocity _helicopter, -0.00036] call uksf_air_apache_fnc_fcsSolve
*/
params ["_origin", "_aimPoint", "_targetVelocity", "_speed", "_platformVelocity", "_friction"];

private _step = 0.01;
private _gravity = [0, 0, -9.8066 * _step];
private _aim = _aimPoint;
private _target = _aimPoint;
private _timeOfFlight = 0;
private _reachable = false;

for "_i" from 1 to 4 do {
    private _toTarget = _target vectorDiff _origin;
    private _range = vectorMagnitude _toTarget;
    private _axis = vectorNormalized _toTarget;
    private _position = _origin;
    private _previous = _origin;
    private _velocity = ((vectorNormalized (_aim vectorDiff _origin)) vectorMultiply _speed) vectorAdd _platformVelocity;
    private _time = 0;
    private _travel = 0;
    _reachable = false;
    while {!_reachable && {_time < 10}} do {
        _previous = _position;
        private _velocityPrev = _velocity;
        _velocity = _velocity vectorAdd ((_velocity vectorMultiply (_friction * (vectorMagnitude _velocity) * _step)) vectorAdd _gravity);
        _position = _position vectorAdd (((_velocityPrev vectorAdd _velocity) vectorMultiply 0.5) vectorMultiply _step);
        _time = _time + _step;
        _travel = (_position vectorDiff _origin) vectorDotProduct _axis;
        if (_travel >= _range) then {_reachable = true};
    };
    if (!_reachable) exitWith {};
    private _stepTravel = (_position vectorDiff _previous) vectorDotProduct _axis;
    if (_stepTravel > 0) then {
        private _overshoot = (((_travel - _range) / _stepTravel) max 0) min 1;
        _position = _position vectorDiff ((_position vectorDiff _previous) vectorMultiply _overshoot);
        _time = _time - _step * _overshoot;
    };
    _timeOfFlight = _time;
    _aim = _aim vectorAdd (_target vectorDiff _position);
    _target = _aimPoint vectorAdd (_targetVelocity vectorMultiply _timeOfFlight);
};

[vectorNormalized (_aim vectorDiff _origin), _timeOfFlight, _reachable]
