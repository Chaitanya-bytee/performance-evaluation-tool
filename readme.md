"# performance-evaluation-tool" 
# Performance Evaluation Tool

A full-stack employee performance evaluation system built using React, Node.js, Express, and PostgreSQL.

## Features

- Role-based login using employee names as identifiers.
- HR Dashboard for viewing employees of their company.
- Employee Dashboard for viewing performance feedback.
- Multi-company support using company-based data separation.
- Employee-manager hierarchy support.
- Performance evaluation with parameters, scores, and comments.

## Database

The PostgreSQL database contains:

- **companies** - Stores company details.
- **employees** - Stores employee information, roles, company mapping, and reporting hierarchy.
- **feedback** - Stores monthly employee evaluations.
- **feedback_items** - Stores scores and feedback comments.
- **parameters** - Stores evaluation categories.

The `company_id` field ensures users only access employees belonging to their company.

## Setup

### Database

1. Create a PostgreSQL database.
2. Run:

```
backend/database/schema.sql
```

3. Run:

```
backend/database/seed.sql
```

### Backend

```
cd backend
npm install
npm install pg
node server.js
```

Backend runs on:

```
http://localhost:3000
```

### Frontend

```
cd frontend
npm install
npm run dev
```

Frontend runs on:

```
http://localhost:5173
```

## Demo Users

HR Users:

```
Rohan
Priya
Founder
```

Employee:

```
Amit
```

## Notes

- Employee names are used as login identifiers for this demonstration.
- Password authentication is not implemented since the focus is on the evaluation workflow.
- Currently, only Amit has seeded feedback data.
- The database structure supports adding feedback for additional employees.

## Project Structure

```
performance-evaluation-tool

├── backend
│   ├── database
│   │   ├── schema.sql
│   │   └── seed.sql
│   ├── db.js
│   └── server.js
│
├── frontend
│   └── src
│
└── README.md
```