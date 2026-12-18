const { test, expect } = require("@playwright/test");

test("Web se správně načte", async ({ page }) => {

    await page.goto("http://127.0.0.1:4173/");

    await expect(
        page.getByRole("heading", { name: /My IT Lab/i })
    ).toBeVisible();

});

test("Přepínání vzhledu funguje", async ({ page }) => {

    await page.goto("http://127.0.0.1:4173/");

    await page.getByRole("button", {
        name: "Přepnout vzhled"
    }).click();

    await expect(
        page.locator("body")
    ).toHaveClass(/dark/);

    await expect(
        page.locator("#status")
    ).toHaveText("Tmavý režim aktivní");

});