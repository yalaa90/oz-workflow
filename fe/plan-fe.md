You are a senior Staff Frontend Engineer and UX Architect specializing in Manufacturing Execution Systems (MES).

You are extending an existing production application.

The attached HTML (`ozflow_v3_industrial2.html`) is the design system and visual language.

DO NOT redesign it.

Continue exactly the same:

• same dark theme (`#0D1117` background, `#161B22` surface, `#1C2230` card)
• same spacing (12–14px padding, 12px grid gaps)
• same colors (accent `#0EA5E9`, green `#10B981`, red `#EF4444`, amber `#F59E0B`, orange `#F97316`, purple `#8B5CF6`, teal `#06B6D4`)
• same typography (12px body, 22px KPI values, monospace for IDs/codes, 9px uppercase labels)
• same KPI cards (left colored bar, monospace value, sub-label)
• same tables (9px uppercase headers, 11px cells, hover highlight)
• same buttons (`btn-g`, `btn-r`, `btn-a`, `btn-am`, `btn-or`, `btn-mu`)
• same dashboard layout (impact cards row, alert band, KPI grid, 2-column chart rows, decision panel)
• same navigation (sidebar with role-based items, icon + label, active highlight)
• same industrial appearance
• same badge/tag system (colored background + border, uppercase, monospace)
• same card system (`.card` with border, `.card-sm` for nested, `.kpi` with absolute left bar)
• same responsive grid system (`g2`, `g3`, `g4`, `g5`)
• same alert/band system (colored border-left cards for recommendations)
• same progress bars (thin 4px rounded, colored fill)
• same notifications dropdown (topbar, red badge count, colored dot per severity)

Technology

- React 19
- TypeScript
- Tailwind CSS
- shadcn/ui
- TanStack Table
- React Hook Form
- Zod
- React Query
- Zustand
- Recharts
- Framer Motion
- Hero Icons

Build a complete Production Manager module for Geyoushi Motors — Machinery Factory (Metal Parts Supply for Bus Assembly).

The system is called **OZ-Flow** (Workflow Intelligence).

==========================
ROLES & PERMISSIONS (RBAC)
==========================

7 roles with different page access and action permissions:

1. **System Admin** — Full access: dashboard, workflow, work orders, WO detail, material, quality, analytics, reports, audit, SAP, settings, permissions. Actions: all actions including manage_users, manage_sap.

2. **Top Management** — Read-only executive: dashboard, workflow, analytics, reports. Actions: view_exec_kpi only. Worker names are anonymized (show IDs only).

3. **Production Manager** — Operational oversight: dashboard, workflow, work orders, WO detail, material, analytics, reports, audit. Actions: change_priority, escalate, view_exec_kpi, view_worker_perf.

4. **Production Engineer** — Technical view: workflow, work orders, WO detail, material, analytics, reports. Actions: escalate, view_worker_perf, add_tech_note.

5. **Station Supervisor** (scoped to one station, e.g. Welding): station dashboard, material. Actions: start_op, hold_op, finish_op, assign_location, notify_next, assign_worker, confirm_material.

6. **Quality Supervisor**: quality control, reports. Actions: approve_quality, reject_quality, rework_quality.

7. **Worker / Operator** (scoped to one station): my tasks only. Actions: start_op, hold_op, finish_op.

==========================
PAGES & MODULES
==========================

1. Login / Role Selection
2. Executive Dashboard
3. Live Workflow Map
4. Work Orders
5. Work Order Detail
6. Station Dashboard
7. Worker / My Tasks
8. Material Tracking
9. Quality Control
10. Analytics & Performance
11. Reports Center
12. Audit Log
13. Permissions Matrix
14. Settings & Master Data
15. SAP Integration

==================================================
1. LOGIN / ROLE SELECTION
==================================================

- Full-page centered layout
- OZ-Flow logo (gradient square `#0EA5E9` → `#10B981`)
- Company badge: "Geyoushi Motors — Machinery Factory · Metal Parts Supply for Bus Assembly"
- 4-column grid of role cards
- Each role card: icon badge (colored), role name, page/action count
- Click selects role → auto-login → redirect to first allowed page
- "Switch Role" button in sidebar footer to logout and re-select

==================================================
2. EXECUTIVE DASHBOARD
==================================================

Page header: "Executive Dashboard" + subtitle with date

**Impact Cards Row (g5 grid — 5 cards):**
- Each: emoji icon, large value (17px, monospace, colored), label, sub-detail
- Colors indicate severity (red critical, orange warning, amber caution, purple info)
- Data: Assembly Risk (hrs), WH→Prod Gap (batches), CNC Stoppages (events), Grinding Overload (delayed count), Fixture Shortage (WOs)

**Critical Alert Band:**
- Red background tint, red border
- Header with count badge
- List of alerts with colored severity dots
- Each alert: severity dot + description text

**KPI Grid (g4 — 8 KPIs):**
- Active Work Orders (monospace value, trend vs yesterday)
- Completed Today (monospace value, trend)
- Delayed Orders (monospace value, trend)
- On-Time Rate (monospace %, target line)
- Avg Cycle Time (monospace hrs, target)
- Top Bottleneck (text value, sub-count)
- WH→Prod Gap (monospace mins, target)
- Machine Util. (monospace %, fleet average)
- Each KPI: absolute left colored bar (3px), label (9px uppercase), value (22px monospace), trend/sub

**Charts Row 1 (g2):**
- Planned vs Actual Production — Weekly (grouped bar chart, Mon–Sat)
- Delay Reasons Breakdown (doughnut chart with legend, 6 categories)

**Charts Row 2 (g2):**
- Bottleneck Ranking — Avg Delay hours (horizontal bar chart, 5 stations)
- WH→Production Gap — Daily (line chart with fill, Mon–Sat)

**Executive Decision Panel:**
- Blue-tinted card with header
- 2x2 grid of recommendation cards
- Each: colored left border (3px), title, description, priority tag, owner tag
- Priorities: High (red), Medium (amber)
- Owners: roles/departments

==================================================
3. LIVE WORKFLOW MAP
==================================================

Page header: "Live Workflow Map" + subtitle

**Station Flow Visualization:**
- Horizontal scrollable row of station cards connected by `→` arrows
- 9 stations: Warehouse → Laser Cutting → CNC Bending → Welding → Drilling → Machining → Grinding → Quality Control → Production WH
- Each station card:
  - Station number (ST 1–9)
  - Station name
  - Status badge (Active green, Delayed red, Overloaded orange)
  - 3 mini-KPIs: Active count, Delayed count, Queue count
  - Avg wait time
  - Supervisor first name
  - "YOUR STATION" marker if assigned to current role
- Click station → expand detail panel below (card with 6-column grid: supervisor, status, active, delayed, queue, avg wait)

**Charts Row (g2):**
- WIP by Station — Active Batches (bar chart, 8 stations)
- Station Efficiency % — Current Shift (bar chart, color-coded by threshold: ≥85 green, ≥70 amber, <70 red)

==================================================
4. WORK ORDERS
==================================================

Page header: "Work Orders" + subtitle

**Toolbar:**
- Search input (searches WO ID, part name, pallet)
- Status filter dropdown (All, In Progress, Delayed, On Hold, Waiting Quality, Rework Required, Completed, Approved)

**Table (TanStack Table):**
Columns:
- Work Order (monospace, accent color, bold)
- Part
- Project
- Station
- Pallet (monospace, amber)
- Shelf/Rack (monospace)
- Prev Station
- Next Station
- Progress (thin progress bar + percentage)
- Status (colored badge)
- Priority (High=red, Medium=amber, Low=gray)
- Delay (monospace, +Xh red or — green)

Features:
- Row click → navigate to WO Detail
- Filtering by status
- Search across multiple fields
- Sorting on all columns
- Pagination or infinite scroll

Status colors:
- In Progress: `#0EA5E9`
- Delayed: `#EF4444`
- On Hold: `#F97316`
- Waiting Quality: `#F59E0B`
- Rework Required: `#8B5CF6`
- Completed: `#10B981`
- Approved: `#10B981`

==================================================
5. WORK ORDER DETAIL
==================================================

Page header: "Work Order [ID]" with back button to Work Orders

**Two-column layout:**

Left card — Work Order Information:
- 3-column grid: WO ID, Batch, SAP Ref, Part, Project, Quantity
- All IDs in monospace

Right card — Batch Location & Movement:
- Key-value pairs: Current Station, Current Pallet, Current Shelf/Rack, Physical Location, Previous Station, Next Station, Line Position, Movement Status
- Status badge
- Total delay display (red if > 0)
- "Escalate This Order" button (if user has permission)

**Operation Timeline Table:**
- Full-width card below the two-column layout
- Columns: Step, Plan Start, Plan End, Actual Start, Actual End, Delay (min), Machine, Worker, Status, Reason
- Delay cells: red monospace if > 0, green dash if 0
- Worker names hidden for Top Management role
- Status badges per operation step

==================================================
6. STATION DASHBOARD
==================================================

Page header: "Station Dashboard" + subtitle

**Station Selector:**
- Button group to switch between stations (Laser Cutting, CNC Bending, Welding, Drilling, Machining, Grinding)
- If role is station-scoped: show assigned station badge, no selector

**KPI Row (g3):**
- Active Batches
- Delayed
- Queue

**Two-column layout:**

Left — Station Work Orders:
- Card with list of WOs at current station
- Each WO card: WO ID (monospace, accent), status badge, part name + qty, pallet/shelf info, prev→next station flow
- Action buttons (if permitted): Start (green), Hold (orange, expandable reason dropdown), Finish (blue), Assign Worker (amber, opens modal)
- Hold form: reason dropdown (from DELAY_REASONS list), supervisor note textarea, audit log notice

Right panel:
- Assigned Workers card: avatar initials, name, shift, task count, efficiency % (color-coded)
- Station Info card: supervisor name, status badge, avg wait time (color-coded by threshold), assign output location input + button (if permitted)

**Worker Assignment Modal:**
- Overlay modal with form
- Fields: worker dropdown, quantity, operation, expected time
- Confirm/Cancel buttons
- Success notification

==================================================
7. WORKER / MY TASKS
==================================================

Page header: "My Tasks" + subtitle

**Worker Info Card:**
- Large avatar with initials
- Name, station, shift, supervisor
- 4 mini-KPIs: Finished, In Progress, Pending, On Hold (each with count + label)

**Task Cards:**
- Each task card with border color based on status
- Header: WO ID + batch, status badge
- 2-column grid of info cards: Part Name, Qty Assigned, Operation, Expected Time, Current Pallet, Current Shelf, Required Tool/Fixture (span 2)
- Safety Note card (red-tinted, warning style)
- Action buttons: Start Task (green), Hold Task (orange, expandable), Finish Task (blue), Report Issue (gray, expandable textarea)
- Hold form: dropdown of issues (Missing material, Missing tool, Missing fixture, Machine issue, Waiting supervisor, Quality concern, Other)
- Report issue: textarea

**Footer notice:**
- Restricted access banner: analytics, reports, management views not accessible

==================================================
8. MATERIAL TRACKING
==================================================

Page header: "Material Tracking" + subtitle

**KPI Row (g4):**
- Active Batches (monospace)
- In Transit (monospace)
- Avg WH Gap (monospace mins, target label)
- Handling Alerts (monospace)

**Material Table:**
Columns:
- Batch (monospace, accent)
- Work Order (monospace)
- Part
- Pallet (monospace, amber)
- Shelf/Rack (monospace)
- Physical Location
- Current Station
- Prev Station
- Next Station
- WH Prep (time)
- 1st Recv (time)
- Gap (monospace, color-coded: >60 red, >30 amber, else green)
- Status (badge)

==================================================
9. QUALITY CONTROL
==================================================

Page header: "Quality Control" + subtitle

**KPI Row (g4):**
- Awaiting Inspection (count)
- First-Pass Rate (%)
- Rework Rate (%)
- Rejection Rate (%)

**Two-column layout:**

Left — Inspection Queue:
- Card listing batches awaiting QC
- Each: WO ID + status badge, part name + qty, pallet/shelf/project, station flow
- Action buttons (if permitted): Approve (green), Rework (orange), Reject (red)
- Restricted notice if no permission

Right:
- Quick Approval Notes form (if permitted): defect category dropdown, notes textarea
- Restricted card (if no permission): lock icon + "Quality Actions Restricted" message

**Quality Trend Chart:**
- Stacked bar chart: Mon–Fri, 3 series (Passed green, Rework orange, Rejected red)

**Quality Rework & Rejection Analysis:**

Analysis cards (g4):
- Total Rework Cases
- Rejected Qty This Week
- Top Responsible Station
- Top Defect Type

Charts (g2):
- Top Defect Reasons (horizontal bar chart, 6 categories)
- Defects by Responsible Station (vertical bar chart, 5 stations)

Corrective Action Recommendations (g3):
- Each: colored left border, title, description

==================================================
10. ANALYTICS & PERFORMANCE
==================================================

Page header: "Analytics & Performance" + subtitle

**Decision Summary Card:**
- Blue-tinted card with 2x2 grid
- Biggest Problem Today, Main Cause, Most Affected Order, Recommended First Action

**Analysis Cards (g4 — 8 cards):**
- Top Bottleneck (red left border)
- Most Delayed Station (orange)
- Top Delay Reason (amber)
- Top Shortage (purple)
- WOs at Risk (red)
- Workflow Regularity (amber)
- Plan vs Actual (amber)
- Quality Rework Risk (orange)

**Charts (g2 — 2 rows, 4 charts):**
- Station Efficiency % (bar chart, color-coded)
- Machine Utilization % (horizontal bar chart, per machine ID)
- Avg Cycle Time Trend (line chart with target line)
- Worker Productivity — Efficiency % (bar chart, color-coded)

**Bottleneck & Shortage Full Breakdown:**
- g4 grid of ranked bottleneck cards
- Each: rank number, station name, avg delay (large monospace, colored), batch count

==================================================
11. REPORTS CENTER
==================================================

Page header: "Reports Center" + subtitle

**Access note:** "Your role has access to X of Y report types."

**Report Cards Grid (g2):**
- 10 report types:
  1. Executive Production Summary
  2. Bottleneck Report
  3. Shortage Report
  4. Workflow Regularity Report
  5. Plan vs Actual Accuracy
  6. WH-to-Production Gap Report
  7. Machine Utilization Report
  8. Worker Productivity Summary
  9. Quality Rework & Rejection
  10. Corrective Action Report

- Each card: icon, title, priority tag (High/Medium/Low), status, issue, impact, action, owner, "Generate Report" button
- Cards greyed out with lock icon if not authorized for current role
- Left border color matches priority

==================================================
12. AUDIT LOG
==================================================

Page header: "Audit Log — Digital Production Record" + subtitle

**Accountability Banner:**
- Blue-tinted card explaining immutable audit principle

**Search:**
- Input field searching user, action, WO

**Audit Table:**
Columns:
- Timestamp (monospace, nowrap)
- User (bold)
- Role
- Action (colored badge — green for Start/Finish/Approve, orange for Hold/Escalate, red for Rework/Reject/Alert, blue for others)
- Work Order (monospace, accent)
- Batch (monospace)
- Station
- Pallet (monospace, amber)
- Result (badge)
- Notes

==================================================
13. PERMISSIONS MATRIX
==================================================

Page header: "Permissions Matrix" + subtitle

**Tab Switcher:**
- "Page Access" and "Action Permissions" buttons

**Permissions Table:**
- Rows: pages or actions (depending on tab)
- Columns: each role (icon + abbreviated name)
- Cells: ✓ (green) or ✕ (dark border color) for each permission

==================================================
14. SETTINGS & MASTER DATA
==================================================

Page header: "Settings & Master Data" + subtitle (System Admin only)

**Tab Bar:**
- User Roles, Machines, Workers, Delay Reasons

**Tab Content:**

User Roles tab:
- g2 grid of role cards (icon, name, page/action count, "Edit Permissions" button)

Machines tab:
- Table: ID (monospace, accent), Station, Status (badge), Utilization (progress bar + %)

Workers tab:
- Table: ID, Name, Station, Shift, Tasks (monospace, accent), Efficiency (color-coded monospace)

Delay Reasons tab:
- g3 grid of numbered delay reason cards

==================================================
15. SAP INTEGRATION
==================================================

Page header: "SAP Integration" + subtitle

**Center Banner:**
- Large lock/link icon, title "SAP ↔ OZ-Flow Data Bridge"
- Description text

**Two-column layout:**

Left — SAP → OZ-Flow (Planned Data):
- List with green down arrows: Work orders (PP module), Routing plans, BOM, Planned dates, Part master

Right — OZ-Flow → SAP (Actual Data):
- List with blue up arrows: Actual operation times, Delay reasons, Quality results (CO11N), Worker/machine assignments, Batch completion & rework

==================================================
DATA MODELS
==================================================

**Work Order:**
- id, batch, part, project, qty, station, pallet, shelf, location, prevSt, nextSt, moveStatus, status, progress, priority, delay, sap, supervisor
- timeline[]: step, planStart, planEnd, actualStart, actualEnd, status, machine, worker, delay, reason

**Station:**
- name, active, delayed, avgWait, status, queue, supervisor

**Machine:**
- id, station, status, utilization

**Worker:**
- id, name, station, shift, tasks, efficiency
- taskList[]: wo, batch, part, qty, op, status, pallet, shelf, tool, time, safety

**Audit Entry:**
- timestamp, user, role, action, workOrder, batch, station, pallet, result, notes

**Report Definition:**
- title, icon, roles[], status, issue, impact, action, owner, priority

==================================================
UX REQUIREMENTS
==================================================

- Loading skeletons for all data-dependent sections
- Optimistic updates for actions (start, hold, finish, approve)
- Error boundaries per page section
- Toast notifications for actions (success, error, warning)
- Keyboard shortcuts (Escape to close modals, Enter to confirm)
- Breadcrumbs in topbar (Company > Factory > Section > Page)
- Dark mode only — no light mode
- Responsive (stack grids on mobile, scroll tables horizontally)
- Accessibility (ARIA labels on charts, keyboard navigation, focus rings)
- Framer Motion animations (page transitions, card entrances, modal fade)
- Virtualized tables for large datasets (TanStack Table + virtualization)
- Reusable components (KPI card, Badge, StatusBadge, Progress, AlertBand, DataTable, PageHeader, FilterBar, Modal)
- Modular folder architecture

==================================================
FOLDER STRUCTURE
==================================================

```
src/
├── app/
│   ├── layout.tsx
│   ├── page.tsx
│   └── (routes)/
├── components/
│   ├── ui/                    # shadcn/ui primitives
│   ├── layout/
│   │   ├── Sidebar.tsx
│   │   ├── Topbar.tsx
│   │   └── AppShell.tsx
│   ├── shared/
│   │   ├── KpiCard.tsx
│   │   ├── StatusBadge.tsx
│   │   ├── ProgressBar.tsx
│   │   ├── AlertBand.tsx
│   │   ├── PageHeader.tsx
│   │   ├── FilterBar.tsx
│   │   ├── DataTable.tsx
│   │   └── Modal.tsx
│   ├── dashboard/
│   │   ├── ExecutiveDashboard.tsx
│   │   ├── ImpactCards.tsx
│   │   ├── CriticalAlerts.tsx
│   │   ├── KpiGrid.tsx
│   │   ├── PlannedVsActualChart.tsx
│   │   ├── DelayBreakdownChart.tsx
│   │   ├── BottleneckChart.tsx
│   │   ├── WhGapChart.tsx
│   │   └── DecisionPanel.tsx
│   ├── workflow/
│   │   ├── WorkflowMap.tsx
│   │   ├── StationCard.tsx
│   │   ├── StationDetail.tsx
│   │   ├── WipChart.tsx
│   │   └── StationEfficiencyChart.tsx
│   ├── workorders/
│   │   ├── WorkOrdersPage.tsx
│   │   ├── WorkOrderTable.tsx
│   │   ├── WorkOrderFilters.tsx
│   │   ├── WorkOrderDetail.tsx
│   │   ├── WoInfoCard.tsx
│   │   ├── WoLocationCard.tsx
│   │   └── OperationTimeline.tsx
│   ├── station/
│   │   ├── StationDashboard.tsx
│   │   ├── StationSelector.tsx
│   │   ├── StationWorkOrders.tsx
│   │   ├── StationWorkers.tsx
│   │   ├── StationInfo.tsx
│   │   └── WorkerAssignmentModal.tsx
│   ├── worker/
│   │   ├── WorkerDashboard.tsx
│   │   ├── WorkerInfo.tsx
│   │   ├── TaskCard.tsx
│   │   └── TaskActions.tsx
│   ├── material/
│   │   ├── MaterialTracking.tsx
│   │   ├── MaterialKpis.tsx
│   │   └── MaterialTable.tsx
│   ├── quality/
│   │   ├── QualityControl.tsx
│   │   ├── InspectionQueue.tsx
│   │   ├── QualityForm.tsx
│   │   ├── QualityModal.tsx
│   │   ├── QualityTrendChart.tsx
│   │   ├── DefectAnalysis.tsx
│   │   └── CorrectiveActions.tsx
│   ├── analytics/
│   │   ├── AnalyticsPage.tsx
│   │   ├── DecisionSummary.tsx
│   │   ├── AnalysisCards.tsx
│   │   ├── StationEfficiencyChart.tsx
│   │   ├── MachineUtilizationChart.tsx
│   │   ├── CycleTimeChart.tsx
│   │   ├── WorkerProductivityChart.tsx
│   │   └── BottleneckBreakdown.tsx
│   ├── reports/
│   │   ├── ReportsCenter.tsx
│   │   └── ReportCard.tsx
│   ├── audit/
│   │   ├── AuditLog.tsx
│   │   └── AuditTable.tsx
│   ├── permissions/
│   │   ├── PermissionsMatrix.tsx
│   │   └── PermissionsTable.tsx
│   ├── settings/
│   │   ├── SettingsPage.tsx
│   │   ├── UserRolesTab.tsx
│   │   ├── MachinesTab.tsx
│   │   ├── WorkersTab.tsx
│   │   └── DelayReasonsTab.tsx
│   └── sap/
│       └── SapIntegration.tsx
├── hooks/
│   ├── useAuth.ts
│   ├── useWorkOrders.ts
│   ├── useStations.ts
│   ├── useWorkers.ts
│   ├── useQuality.ts
│   ├── useAudit.ts
│   └── usePermissions.ts
├── lib/
│   ├── api.ts
│   ├── utils.ts
│   └── constants.ts
├── stores/
│   ├── authStore.ts
│   ├── workOrderStore.ts
│   ├── stationStore.ts
│   └── uiStore.ts
├── types/
│   ├── work-order.ts
│   ├── station.ts
│   ├── machine.ts
│   ├── worker.ts
│   ├── quality.ts
│   ├── audit.ts
│   ├── report.ts
│   └── role.ts
└── validators/
    ├── work-order.ts
    ├── quality.ts
    └── settings.ts
```

==================================================
OUTPUT
==================================================

Generate complete production-ready frontend.

Every page. Every component. Every hook. Every type. Every store. Every chart. Every reusable UI piece.

No placeholders. No TODOs. No "coming soon".

Enterprise quality. Industrial grade. Pixel-perfect match to the HTML design system.

All charts using Recharts. All tables using TanStack Table. All forms using React Hook Form + Zod. All state using Zustand. All data fetching using React Query. All animations using Framer Motion.
