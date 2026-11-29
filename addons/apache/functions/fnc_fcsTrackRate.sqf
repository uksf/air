#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Samples the M230 bore direction and returns its angular rate.
        A sample older than 0.4 seconds is stale and gives no rate. Samples closer than 0.05 seconds keep the last rate.

    Parameters:
        0: Helicopter <OBJECT>

    Return value:
        Rate of change of the bore unit vector per second <ARRAY>

    Example:
        [_helicopter] call uksf_air_apache_fnc_fcsTrackRate
*/
params ["_helicopter"];

private _now = time;
private _bore = _helicopter weaponDirection QGVAR(m230);
private _sample = _helicopter getVariable [QGVAR(fcsSample), []];
if (_sample isEqualTo [] || {_now - (_sample select 0) > 0.4}) exitWith {
    _helicopter setVariable [QGVAR(fcsSample), [_now, _bore]];
    _helicopter setVariable [QGVAR(fcsRate), [0, 0, 0]];
    [0, 0, 0]
};

_sample params ["_sampleTime", "_sampleBore"];
private _interval = _now - _sampleTime;
if (_interval < 0.05) exitWith {_helicopter getVariable [QGVAR(fcsRate), [0, 0, 0]]};

private _rate = (_bore vectorDiff _sampleBore) vectorMultiply (1 / _interval);
_helicopter setVariable [QGVAR(fcsSample), [_now, _bore]];
_helicopter setVariable [QGVAR(fcsRate), _rate];
_rate
