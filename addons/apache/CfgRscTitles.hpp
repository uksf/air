class RscStructuredText;
class RscTitles {
    class GVAR(fcs) {
        idd = -1;
        movingEnable = 0;
        enableSimulation = 1;
        fadein = 0;
        fadeout = 0;
        duration = 1e+11;
        onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(fcsDisplay),_this select 0)]);
        class controls {
            class Readout : RscStructuredText {
                idc = 1;
                x = "0.40 * safezoneW + safezoneX";
                y = "0.70 * safezoneH + safezoneY";
                w = "0.20 * safezoneW";
                h = "0.04 * safezoneH";
                size = "0.022 * safezoneH";
                shadow = 0;
                colorBackground[] = { 0, 0, 0, 0 };
                class Attributes {
                    align = "center";
                    font = "EtelkaMonospacePro";
                    color = "#00FF40";
                };
            };
        };
    };
};
