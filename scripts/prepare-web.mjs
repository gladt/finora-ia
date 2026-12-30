import { cp, mkdir, access } from "node:fs/promises";

const files = ["index.html", "manifest.webmanifest", "icon.svg", "icon.png"];
await mkdir("www", { recursive: true });
for (const file of files) {
  try {
    await access(file);
    await cp(file, `www/${file}`);
  } catch {
    if (file === "index.html") throw new Error("index.html is required to build Finora.");
    console.warn(`Optional asset not found: ${file}`);
  }
}
console.log("Finora web assets copied to www/ for Capacitor.");
