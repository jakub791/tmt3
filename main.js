import { defineMod } from "tmt";
import { prestige } from "./src/prestige";

defineMod({
    info: {
        id: "my-mod",
        name: "My Mod",
        author: "Your Name",
        version: "0.0.0",
        pointsName: "points",
        initialPoints: 0,
        startLayer: prestige
    },

    layers: [prestige],

    pointGain: context => context.stateOf(prestige).points.add(1)
});