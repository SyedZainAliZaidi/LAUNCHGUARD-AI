# LaunchGuard AI 🛡️
> **AI Pre-Launch Security Assessment & Threat Modeling Platform**
> Simulates a pre-release product security review team before launch.

---

## ⚡ Overview
**LaunchGuard AI** automates pre-release product security reviews by analyzing application source code, architecture briefs, OpenAPI 3.0 specifications, and cloud configurations. It evaluates threats across trust boundaries, correlates vulnerabilities against known CVEs and CISA KEV feeds, computes an authoritative **0–100 Launch Readiness Score**, issues a **Go / Conditional / No-Go Launch Verdict**, and produces **code-level unified git diff patches**.

---

## 🎨 Design System & Aesthetic (Strict)
Built following an **editorial-tech aesthetic** inspired by Linear, Stripe, and Vercel:
- **60% Neutral Base**: Deep matte obsidian and charcoal surfaces (`#0B0D10` / `#111318`) with crisp 1px borders (`#1F242D`).
- **30% Secondary Brand Tone**: Muted slate/steel surfaces (`#161A22`) and cool-grey typography (`#9CA3AF` / `#E5E7EB`).
- **10% Accent Color**: High-contrast muted emerald (`#10B981`) reserved strictly for primary CTAs, active states, and critical indicators.
- **Clean Typography**: Inter for interfaces, JetBrains Mono for code diffs, routes, and CVE identifiers.

---

## 🤖 AI Model Routing Architecture

| Specialist Agent | AI Model | Function |
|---|---|---|
| **1. Ingestion & Recon Parser** | `gemini-3.5-flash-lite` | High-volume file tree triage, OpenAPI route mapping, auth middleware indexing |
| **2. STRIDE Threat Modeler** | `gemini-4-carbon` | Architectural decomposition into Actors, Processes, Data Stores, Trust Boundaries & Attack Paths |
| **3. Code & Logic Auditor** | `gemini-4-carbon` + Semgrep | Detects IDOR, SQL injection, SSRF, XSS, and hardcoded secrets with calibrated confidence scoring |
| **4. Supply Chain & IaC Auditor** | `gemini-4-hydrogen` + OSV + NVD/CISA | Checks dependencies against OSV.dev, enriches with official NVD CVSS scores & CISA KEV active zero-days |
| **5. Remediation & Launch Gate** | `gemini-4-hydrogen` + OWASP RAG | Computes 0–100 Launch Readiness Score, Go/No-Go verdict & generates verified unified code diffs |
| **RAG Embeddings** | `gemini-embedding-2` | Embeds OWASP ASVS Cheat Sheets & MITRE CWE standards into Supabase `pgvector` |

---

## 🏗️ Repository Layout

```
launchguard-ai/
├── docker-compose.yml              # PostgreSQL (pgvector), Redis, Celery, Backend & Frontend
├── .env.example                    # Environment variable template
├── README.md                       # Platform documentation
├── database/
│   ├── init.sql                    # Full PostgreSQL + pgvector schema & RLS policies
│   ├── seed_owasp_cwe.py           # Ingests OWASP Cheat Sheets & CWEs into pgvector
│   └── seed_knowledge.json         # Seeded knowledge base fallback
├── backend/
│   ├── Dockerfile
│   ├── requirements.txt
│   └── app/
│       ├── main.py                 # FastAPI app with CORS, lifespan & WebSocket
│       ├── config.py               # Settings & Gemini model configuration
│       ├── api/                    # REST routes (auth, projects, audits)
│       ├── models/                 # SQLAlchemy ORM & Pydantic schemas
│       ├── services/               # Gemini, OSV.dev, NVD/CISA, Semgrep, RAG
│       ├── agents/                 # 5 Specialist agents + LangGraph Supervisor
│       └── tasks/                  # Celery worker tasks & Redis SSE publisher
├── frontend/
│   ├── Dockerfile
│   ├── package.json
│   ├── tailwind.config.ts
│   └── src/
│       ├── app/
│       │   ├── dashboard/          # Platform metrics & audit history
│       │   ├── audit/new/          # 5-Step New Audit Wizard
│       │   ├── audit/[id]/         # Live Overview & Agent Pipeline Tracker
│       │   ├── audit/[id]/threat-model/  # Interactive React Flow Canvas
│       │   ├── audit/[id]/findings/      # Filterable Findings & Diff Workbench
│       │   ├── audit/[id]/report/        # Sign-off Report (PDF/Markdown export)
│       │   └── login/              # Authentication view
│       └── components/             # UI, Layout, React Flow nodes & Diff viewer
├── demo-vulnerable-app/            # Realistic vulnerable microservice for 1-click test
│   ├── server.js                   # Express app with SQLi, SSRF, IDOR, and hardcoded secrets
│   ├── openapi.yaml                # OpenAPI 3.0 specification
│   ├── package.json
│   └── Dockerfile
└── tests/
    ├── test_agents.py              # Unit tests for all 5 specialist agents
    ├── test_e2e_audit.py           # Full end-to-end audit integration test
    └── test_api.py                 # REST API endpoints test suite
```

---

## 🚀 Quickstart & One-Click Test

### 1. Clone & Configure
```bash
cp .env.example .env
# Provide GEMINI_API_KEY in .env (optional for local mock/demo mode)
```

### 2. Run with Docker Compose
```bash
docker-compose up --build
```
- **Frontend Dashboard**: `http://localhost:3000`
- **FastAPI Documentation**: `http://localhost:8000/docs`
- **Demo Vulnerable App**: `http://localhost:4000`

### 3. Run the Test Suite
```bash
# Run all unit and integration tests:
python -m pytest tests/test_agents.py tests/test_e2e_audit.py -v
```

---

## 🛡️ Strict Defensive Scope
LaunchGuard AI is engineered strictly for **defensive white-box/grey-box pre-launch analysis**. It does not perform active network exploitation, live payload firing, or denial of service attacks. All generated remediation diffs adhere directly to OWASP ASVS and NIST recommendations.
