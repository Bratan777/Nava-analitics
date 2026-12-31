# Nava Analytics

An open-source analytics workspace for organizing, searching, and reviewing virtual asset licensing registries and mining permit records.

## What Problem It Solves

Tracking licensed virtual asset service providers, trading platforms, and mining operators often relies on scattered spreadsheets or static tables. Nava Analytics brings registry records and basic compliance-oriented filtering into one structured interface to make review and analysis faster and easier to audit.

Note: This repository is an independent open-source project and uses only public or synthetic demonstration data. It does not store confidential government records, personal data, or live financial intelligence feeds.

## Who Uses This and Why It Matters

Nava Analytics is built for analysts, researchers, and developers working with virtual asset and blockchain licensing data in Central Asia (focused initially on Kyrgyzstan). It helps users explore which entities hold active permits, compare categories such as exchanges and mining operations, and organize public registry information into repeatable analytical views. Without an open-source tool like this, small teams and self-taught builders in emerging markets have to build registry parsing and filtering workflows from scratch for every project. I am the primary maintainer, actively learning, testing new features, and expanding the tool throughout the year.

## Key Features

- Structured viewing and filtering of virtual asset and mining registry records
- Searchable overview of licensed entities and permit statuses
- Foundation for analytical summaries and compliance-style data review
- Built with modular code to support future open-source data connectors

## Quick Start

1. Clone the repository:
   ```bash
   git clone [https://github.com/Bratan777/Nava-analitics.git](https://github.com/Bratan777/Nava-analitics.git)
   cd Nava-analitics# KG VA Analytics — Сверка реестров НАВА, Госфиннадзора и ГНС КР

**An analytical web platform for interagency cross-checking, discrepancy detection, tax compliance, and analysis of affiliations among participants in the virtual assets market of the Kyrgyz Republic.**

## Data Sources

1. **National Agency for Virtual Assets and Blockchain Technologies (NAVA KR)** (`https://nava.gov.kg/registries`) — virtual asset exchange operators, virtual asset trading operators (cryptocurrency exchanges), and miners (lists and full profiles containing Taxpayer Identification Number (TIN), OKPO code, registration number, license details, management information, address, and relevant orders).

2. **State Financial Supervision Service of the Kyrgyz Republic** (`https://fsa.gov.kg/реестры/`) — data extraction via the official WordPress JSON REST API (`wp-json/wp/v2/posts`): categories covering the registers of Virtual Asset Service Providers (VASPs) (99, 98, 97), as well as the news and regulatory orders feed (category 65).

3. **State Tax Service of the Kyrgyz Republic (STS KR)** (`https://sti.gov.kg/`) — publicly available taxpayer registers via the public API (`sti.gov.kg/api`):
   - Lists of taxpayers with significant tax arrears (`.xlsx`, 2025–2026), including restoration of leading zeros in 14-digit TINs.
   - Lists of inactive legal entities subject to compulsory cancellation of tax registration (`.pdf`, stages 1–3).

## Quick Start on Other Computers

### Windows (one-click launch, Python 3.11+)

Double-click `start_windows.bat` — the script will automatically create a virtual environment, install the required packages, and open the application interface in your browser.

### macOS / Linux

```bash
./start_mac_linux.sh
```

### Building a Standalone `.exe` for Windows (runs on PCs without Python)

- **On Windows:** Double-click `build_exe_windows.bat` → the executable will be generated at `dist\KG-VA-Analytics.exe`.
- **Via GitHub Actions:** When changes are pushed to GitHub, the workflow `.github/workflows/build-windows-exe.yml` automatically builds a native `KG-VA-Analytics.exe` (available under **Actions → Artifacts**).

## Office Server (Docker) and Password Protection

```bash
docker compose up -d
```

To enable login and password authentication:

- Enable authentication directly in the interface (**“Reports & Import” → “Security & Authentication”**), or
- Set the environment variables `KGVA_AUTH_USER` and `KGVA_AUTH_PASS` (for example, in `docker-compose.yml`).
