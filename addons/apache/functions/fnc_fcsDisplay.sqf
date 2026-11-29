#include "script_component.hpp"
/*
    Author:
        Tim Beswick

    Description:
        Shows the M230 fire-control range and warnings in the gunner sight, and keeps the bore track rate sampled
        so the first round of a burst has lead. Runs as a per-frame handler on clients.

    Parameters:
        None

    Return value:
        Nothing

    Example:
        [uksf_air_apache_fnc_fcsDisplay, 0.2] call CBA_fnc_addPerFrameHandler
*/
private _helicopter = objectParent player;
private _active = _helicopter isKindOf QGVAR(base)
    && {gunner _helicopter isEqualTo player}
    && {cameraView isEqualTo "GUNNER"}
    && {(_helicopter currentWeaponTurret [0]) isEqualTo QGVAR(m230)};

private _display = uiNamespace getVariable [QGVAR(fcsDisplay), displayNull];
if (!_active) exitWith {
    if (!isNull _display) then {QGVAR(fcs) cutText ["", "PLAIN"]};
};

[_helicopter] call FUNC(fcsTrackRate);

if (isNull _display) then {
    QGVAR(fcs) cutRsc [QGVAR(fcs), "PLAIN", 0, false];
    _display = uiNamespace getVariable [QGVAR(fcsDisplay), displayNull];
};

private _lased = _helicopter getVariable [QGVAR(fcsPoint), []];
private _text = if (_lased isEqualTo []) then {
    format ["<t color='#FFB000'>RNG %1 DEFAULT - LASE</t>", FCS_DEFAULT_RANGE]
} else {
    private _sight = _helicopter modelToWorldVisualWorld (_helicopter selectionPosition "gunnerview");
    format ["RNG %1", round (_sight vectorDistance _lased)]
};

(missionNamespace getVariable [QGVAR(fcsLaseState), ["", -1]]) params ["_warning", "_warningTime"];
if (_warning isNotEqualTo "" && {time - _warningTime < 4}) then {
    _text = format ["%1 <t color='#FFB000'>%2</t>", _text, _warning];
};

(_display displayCtrl 1) ctrlSetStructuredText parseText _text;
