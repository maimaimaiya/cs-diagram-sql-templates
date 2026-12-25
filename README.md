# CS Diagram & SQL Templates (`cs-diagram-sql-templates`)

Free, normalized MySQL `CREATE TABLE` DDL schemas and ISO 5807 flowchart arrow-syntax templates for computer science courses, DBMS labs, system design interviews, and final-year capstone reports.

Every template below opens directly in **[AIDrawTool](https://aidrawtool.com/)** (browser-local SQL parsing, academic black-and-white notation, Crow's Foot / Chen ER view switching, and three-line data dictionary tables).

---

## Relational Database Schemas (MySQL DDL → ER Diagrams)

| System | Tables / FKs | SQL File | Interactive Preview |
| --- | --- | --- | --- |
| Library Management System | 5 tables, 4 FKs | [`sql/library.sql`](sql/library.sql) | [Open ER Studio](https://aidrawtool.com/er-diagram-generator?preset=library) · [Full Guide](https://aidrawtool.com/library-management-system-er-diagram) |
| Hospital Appointment System | 5 tables, 4 FKs | [`sql/hospital.sql`](sql/hospital.sql) | [Open ER Studio](https://aidrawtool.com/er-diagram-generator?preset=hospital) · [Full Guide](https://aidrawtool.com/hospital-management-system-er-diagram) |
| Student Course Registration | 5 tables, 4 FKs | [`sql/student.sql`](sql/student.sql) | [Open ER Studio](https://aidrawtool.com/er-diagram-generator?preset=student) · [Full Guide](https://aidrawtool.com/student-management-system-er-diagram) |
| Online Shopping System | 5 tables, 4 FKs | [`sql/ecommerce.sql`](sql/ecommerce.sql) | [Open ER Studio](https://aidrawtool.com/er-diagram-generator?preset=shop) · [Full Guide](https://aidrawtool.com/ecommerce-database-er-diagram) |
| Banking Core Ledger | 4 tables, 3 FKs | [`sql/banking.sql`](sql/banking.sql) | [How to Draw ER from SQL](https://aidrawtool.com/guides/how-to-draw-er-diagram-from-sql) |
| Hotel Room Booking | 4 tables, 3 FKs | [`sql/hotel-booking.sql`](sql/hotel-booking.sql) | [Open ER Studio](https://aidrawtool.com/er-diagram-generator) · [Full Guide](https://aidrawtool.com/hotel-management-system-er-diagram) |

> Need thesis-ready **APA/IEEE three-line tables** from any of these SQL files? Paste the DDL into the [Academic Three-Line Table Generator](https://aidrawtool.com/three-line-table) to export an editable Word `.doc` table.

---

## ISO 5807 Flowchart Templates (Arrow Syntax)

| Workflow | Syntax File | Interactive Preview |
| --- | --- | --- |
| Book Loan Workflow | [`flowcharts/book-loan.txt`](flowcharts/book-loan.txt) | [Open Flowchart Studio](https://aidrawtool.com/flowchart-generator?preset=book-loan) |
| Login & 2FA Verification | [`flowcharts/login-2fa.txt`](flowcharts/login-2fa.txt) | [Open Flowchart Studio](https://aidrawtool.com/flowchart-generator?preset=login-2fa) |
| Order Checkout & Retry Loop | [`flowcharts/order-checkout.txt`](flowcharts/order-checkout.txt) | [Open Flowchart Studio](https://aidrawtool.com/flowchart-generator?preset=order-checkout) |
| CI/CD Staging & Production Deploy | [`flowcharts/cicd-deploy.txt`](flowcharts/cicd-deploy.txt) | [Open Flowchart Studio](https://aidrawtool.com/flowchart-generator?preset=cicd-deploy) |

Browse more ready-made diagrams in [AIDrawTool Flowchart Templates](https://aidrawtool.com/flowchart-templates) and the [CS Final-Year Project Diagrams Guide](https://aidrawtool.com/guides/diagrams-for-final-year-projects).

---

## Arrow Syntax Quick Reference

- `(Start)` / `(End)` — Terminator pill
- `[io] Label` — Input / Output parallelogram
- `[Label]` — Process rectangle
- `{Question?}` — Decision diamond (label outgoing branches with `|Yes|` / `|No|`)

---

## License

MIT — free to reuse in coursework, documentation, tutorials, and open-source projects. Attribution link to [AIDrawTool](https://aidrawtool.com/) appreciated.
