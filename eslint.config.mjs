import js from "@eslint/js";
import globals from "globals";

export default [
    {
        files: ["script.js"],

        languageOptions: {
            sourceType: "script",
            globals: globals.browser
        },

        rules: {
            ...js.configs.recommended.rules
        }
    }
];