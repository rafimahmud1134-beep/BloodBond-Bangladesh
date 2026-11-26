# Blood Donor Finder System (BloodLink & BloodBond Bangladesh)

A comprehensive blood donor finding and management system with nationwide coverage across all 64 districts of Bangladesh.

---

## 🚀 How to Run in VS Code

### Option 1: Standalone HTML Donor Directory (Fastest, Zero-Config)
1. Open the project folder in VS Code.
2. In the Explorer pane, right-click **`index.html`** &rarr; **Open with Live Server** (or install the Live Server extension and press `Alt+L, Alt+O`).
3. Or simply double-click **`index.html`** in Windows File Explorer to open in Chrome/Edge/Firefox.

### Option 2: Full-Stack Next.js Application
Open the integrated terminal in VS Code (`Ctrl + \`` or **Terminal -> New Terminal**):

```powershell
# Navigate to the Next.js app directory:
cd BloodBank

# Start dev server using npm.cmd (bypasses PowerShell script execution restrictions):
npm.cmd run dev
```

Visit **`http://localhost:3000`** in your browser.

> **Note on PowerShell:** If you see `npm.ps1 cannot be loaded because running scripts is disabled`, always use `npm.cmd run dev` or run `.\run.bat`.

### Option 3: Double-Click Launcher
Simply double-click **`run.bat`** at the project root to launch either the Next.js app or the HTML page.

---

## 👥 Demo Login Credentials

| Role | Phone | Password |
|---|---|---|
| **Admin** | `01700000001` | `AdminPassword123!` |
| **Seeker** | `01811111111` | `SeekerPassword123!` |
| **Donors (300+ people)** | `01910000001` to `01910000200` | `DonorPassword123!` |

---

## 🩸 Blood Group Distribution in Database

- **Total Donors:** 311 nationwide
- **Coverage:** All 8 divisions and all 64 districts of Bangladesh
- **Blood Groups:**
  - **O+**: High availability (~27%)
  - **B+**: High availability (~27%)
  - **A+**: (~19%)
  - **AB+**: (~12%)
  - **O-**: Universal red cell donor (~7%)
  - **A-**: (~4%)
  - **B-**: (~3%)
  - **AB-**: Rare recipient / universal plasma (~1%)

---

## 🛠️ Adding More Donors

To add more donors dynamically at any time:
```powershell
node BloodBank/scripts/add-100-users.mjs 201 100
node BloodBank/scripts/sync-all-donors.mjs
node BloodBank/scripts/generate-html-page.mjs
```
