#include "script_component.hpp"

[QGVAR(base), "init", {call FUNC(init)}, true, nil, true] call CBA_fnc_addClassEventHandler;
[QGVAR(base), "getin", {call FUNC(getIn)}] call CBA_fnc_addClassEventHandler;
[QGVAR(base), "getout", {call FUNC(getOut)}] call CBA_fnc_addClassEventHandler;
[QGVAR(base), "fired", {call FUNC(gunShake)}] call CBA_fnc_addClassEventHandler;
[QGVAR(base), "fired", {call FUNC(fcsFired)}] call CBA_fnc_addClassEventHandler;

if (!hasInterface) exitWith {};

addUserActionEventHandler ["lockTarget", "Activate", {call FUNC(fcsLase)}];
[FUNC(fcsDisplay), 0.2] call CBA_fnc_addPerFrameHandler;
