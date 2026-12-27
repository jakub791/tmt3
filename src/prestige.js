import {defineLayer, format, points} from "tmt";

export const prestige = defineLayer({
    id: "prestige",
    name: "Prestige",
    symbol: "P",
    color: "#4caf50",
    row: 0,
    resource: "Prestige Points",

    startState: () => ({
        unlocked: true
    }),

    setup: define => define({
        reset: {
            type: "normal",
            resource: points,
            requires: 10,
            exponent: 0.5
        },

        effectDescription: context => `Your Prestige Points increase Point gain by ${format(context.layerState.points)}`
    })
});