import { chromium } from "playwright";

const base = (process.env.BASE_URL || "https://lakshaykumar20054-debug.github.io").replace(/\/$/, "");
const pages = [
  { path: "sales-demo.html", type: "shared" },
  { path: "project-demos/Excel-Business-Sales-Financial-Dashboard/", type: "shared" },
  { path: "project-demos/Excel-Inventory-Stock-Management/", type: "shared" },
  { path: "project-demos/Power-BI-HR-Analytics-Attrition/", type: "shared" },
  { path: "project-demos/Power-BI-Ecommerce-Customer-Analytics/", type: "shared" },
  { path: "project-demos/Power-BI-Healthcare-Data-Analysis/", type: "shared" },
  { path: "project-demos/Pandas-Retail-Store-Analysis/", type: "shared" },
  { path: "project-demos/NumPy-Data-Analysis-Statistical-Computing/", type: "shared" },
  { path: "project-demos/MySQL-Retail-Sales-Analysis/", type: "retail" },
  { path: "project-demos/MySQL-Employee-HR-Analysis/", type: "employee" },
  { path: "project-demos/Pandas-Customer-Shopping-Analysis/", type: "customer" }
];

const browser = await chromium.launch({ headless: true });
const failures = [];
try {
  for (const item of pages) {
    const page = await browser.newPage();
    const url = base + "/" + item.path;
    try {
      const response = await page.goto(url, { waitUntil: "domcontentloaded", timeout: 90000 });
      if (!response || !response.ok()) throw new Error("HTTP response " + (response?.status() ?? "missing"));

      if (item.type === "shared") {
        await page.waitForFunction(() => document.querySelectorAll("#kpis .dash-kpi").length === 4, null, { timeout: 90000 });
        await page.waitForFunction(() => document.querySelector("#status")?.textContent.includes("Dataset loaded"), null, { timeout: 90000 });
        if (await page.locator("#tableBody tr").count() < 1) throw new Error("No table rows rendered");
        await page.locator("#search").fill("NO_MATCH_EXPECTED_987654");
        await page.waitForFunction(() => document.querySelector("#status")?.textContent.startsWith("Showing 0 of"), null, { timeout: 10000 });
        await page.locator("#reset").click();
        const options = await page.locator("#filter option").count();
        if (options > 1) {
          await page.locator("#filter").selectOption({ index: 1 });
          await page.waitForFunction(() => document.querySelector("#status")?.textContent.startsWith("Showing "), null, { timeout: 10000 });
        }
      } else if (item.type === "employee") {
        await page.waitForFunction(() => document.querySelectorAll("#kpis .kpi").length === 4, null, { timeout: 30000 });
        await page.locator("#search").fill("NO_MATCH_EXPECTED_987654");
        await page.waitForFunction(() => document.querySelector("#recordCount")?.textContent.startsWith("Showing 0"), null, { timeout: 10000 });
        await page.locator("#search").fill("");
        const [download] = await Promise.all([
          page.waitForEvent("download", { timeout: 10000 }),
          page.locator("#export").click()
        ]);
        if (!download.suggestedFilename().endsWith(".csv")) throw new Error("CSV export did not produce a CSV file");
      } else if (item.type === "retail") {
        await page.waitForFunction(() => document.querySelector("#revenueKpi")?.textContent !== "Loading…", null, { timeout: 30000 });
        if (await page.locator("#transactionsBody tr").count() < 1) throw new Error("No transaction rows rendered");
        const select = page.locator("#countryFilter");
        if (await select.locator("option").count() > 1) await select.selectOption({ index: 1 });
      } else if (item.type === "customer") {
        await page.waitForFunction(() => document.querySelector("#status")?.textContent.includes("source rows"), null, { timeout: 90000 });
        await page.waitForFunction(() => document.querySelector("#trend") && window.Chart, null, { timeout: 30000 });
        await page.locator("#search").fill("NO_MATCH_EXPECTED_987654");
        await page.waitForFunction(() => document.querySelector("#rowcount")?.textContent === "0 valid lines", null, { timeout: 10000 });
        await page.locator("#reset").click();
      }
      console.log("PASS " + item.path);
    } catch (error) {
      failures.push(item.path + ": " + error.message);
      console.error("FAIL " + item.path + ": " + error.message);
    } finally {
      await page.close();
    }
  }
} finally {
  await browser.close();
}
if (failures.length) {
  console.error(failures.join("\n"));
  process.exit(1);
}
console.log("All " + pages.length + " live dashboard browser smoke tests passed.");
