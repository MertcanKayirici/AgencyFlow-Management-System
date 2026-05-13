# AgencyFlow Management System

![MYSQL](https://img.shields.io/badge/MYSQL-DATABASE-blue?style=for-the-badge)
![SQL](https://img.shields.io/badge/SQL-ADVANCED-black?style=for-the-badge)
![ARCHITECTURE](https://img.shields.io/badge/ENTERPRISE-ARCHITECTURE-darkblue?style=for-the-badge)

![MIGRATIONS](https://img.shields.io/badge/MIGRATIONS-VERSIONING-darkgreen?style=for-the-badge)
![INDEXING](https://img.shields.io/badge/PERFORMANCE-INDEXING-orange?style=for-the-badge)

![TRIGGERS](https://img.shields.io/badge/TRIGGERS-AUTOMATION-red?style=for-the-badge)
![PROCEDURES](https://img.shields.io/badge/STORED-PROCEDURES-darkred?style=for-the-badge)

![TESTING](https://img.shields.io/badge/TESTING-CONCURRENCY-purple?style=for-the-badge)

Enterprise-inspired advanced MySQL database architecture project designed for workflow management, financial operations, auditing, reporting, and high-performance relational systems.

This project focuses on building a production-style database architecture using modular SQL design, migrations, advanced indexing strategies, transaction safety, concurrency testing, and enterprise-level database engineering concepts.

---

# System Architecture

![System Architecture](docs/diagrams/system_architecture.png)

The system is designed using a modular enterprise-inspired architecture that separates workflow, finance, audit, and notification responsibilities into independent database modules.

---

# Entity Relationship Diagram (ERD)

![ER Diagram](docs/diagrams/er_diagram.png)

The ER diagram demonstrates the relational structure of the AgencyFlow database system, including workflow entities, financial modules, audit structures, and notification components.

---

# Workflow Flow

![Workflow Flow](docs/diagrams/workflow_flow.png)

The workflow subsystem manages the lifecycle of clients, projects, tasks, comments, statuses, and activity tracking.

Main workflow pipeline:

```text
Client → Project → Task → Comment → Activity Tracking
```

---

# Financial Flow

![Financial Flow](docs/diagrams/financial_flow.png)

The financial subsystem simulates enterprise accounting workflows using invoices, payments, ledger transactions, and account balances.

Main financial pipeline:

```text
Invoice → Payment → Ledger Transaction → Ledger Entry → Account Balance
```

---

# Database Lifecycle

![Database Lifecycle](docs/diagrams/database_lifecycle.png)

The project follows a structured database lifecycle architecture including migrations, schema management, constraints, indexing, procedures, triggers, testing, and deployment preparation.

---

## Quick Highlights

- Enterprise-inspired modular database architecture
- Advanced migration-based SQL structure
- Financial & workflow management subsystems
- Concurrency and rollback testing
- Trigger-based automation
- Performance optimization and indexing

--

# Overview

AgencyFlow is a modular database-driven management system built to simulate real-world enterprise backend infrastructure.

The project includes:

- Workflow management
- Financial management
- Audit systems
- Notification systems
- Reporting architecture
- Transaction handling
- Performance optimization
- Security testing
- Concurrency simulations

Unlike traditional single-file SQL projects, this repository follows a scalable enterprise-inspired database architecture.

---

# Features

## Workflow Management

- Project management
- Task assignment system
- Task priorities
- Task status tracking
- Workload analysis
- Activity tracking

---

## Financial System

- Invoice management
- Payment processing
- Ledger transactions
- Account balance tracking
- Financial reporting
- Payment automation

---

## Audit & Monitoring

- Activity logs
- Audit logs
- System event monitoring
- Trigger-based tracking
- Historical record management

---

## Notification System

- Notification queue
- Automated notifications
- Delivery tracking

---

## Advanced Database Features

- Stored Procedures
- Database Functions
- Triggers
- Views
- Composite Indexes
- Constraints
- Soft Delete Architecture
- Migration System
- Transaction Management
- Rollback Testing
- Concurrency Testing
- Deadlock Simulation

---

# Project Structure

```text
database/
│
├── migrations/
├── schema/
│   ├── constraints/
│   ├── functions/
│   ├── indexes/
│   ├── procedures/
│   ├── tables/
│   ├── triggers/
│   └── views/
│
├── seeds/
├── setup/
├── tests/
├── scripts/
└── full_install.sql
```

The architecture separates:
- schema creation
- migrations
- performance optimization
- testing infrastructure
- deployment scripts
- benchmark utilities

to improve maintainability and scalability.

---

# Database Modules

## Authentication Module

Manages:
- users
- roles
- permissions

---

## Workflow Module

Manages:
- clients
- projects
- tasks
- task comments
- priorities
- statuses

---

## Financial Module

Manages:
- invoices
- payments
- ledger transactions
- ledger entries
- account balances

---

## Audit Module

Manages:
- activity logs
- audit logs
- system events

---

## Notification Module

Manages:
- notifications
- notification queues

---

# Advanced Database Concepts

## Stored Procedures

Business operations are centralized using stored procedures.

Examples:
- project creation
- invoice generation
- payment processing
- task assignment

---

## Triggers

Database-level automation includes:
- activity logging
- balance synchronization
- financial updates
- notification generation

---

## Functions

Reusable business calculations:
- invoice totals
- workload calculations
- project cost calculations

---

## Constraints

Database-level integrity protection:
- financial validation
- workflow validation
- user validation

---

## Composite Indexing

Performance optimization using:
- multi-column indexes
- reporting indexes
- workload analysis indexes

---

# Performance Optimization

The project includes:

- advanced indexing strategies
- EXPLAIN analysis
- benchmark scripts
- heavy seed datasets
- reporting optimization
- query stress testing

Performance-related files:

```text
database/scripts/
database/tests/performance/
```

---

# Testing Infrastructure

The project contains advanced SQL testing scenarios.

## Integrity Tests

- foreign key validation
- duplicate prevention
- balance consistency

---

## Concurrency Tests

- transaction race simulation
- deadlock simulation

---

## Rollback Tests

- rollback validation
- transaction failure simulation

---

## Load Tests

- stress testing
- heavy insert simulation

---

## Security Tests

- permission validation
- invalid access simulation

---

# Setup Guide

## 1. Clone Repository

```bash
git clone https://github.com/MertcanKayirici/AgencyFlow-Management-System
```

---

## 2. Open MySQL Client

Example:

```bash
mysql -u root -p
```

---

## 3. Run Full Installation Script

```sql
SOURCE database/full_install.sql;
```

This script automatically:
- creates the database
- installs tables
- installs constraints
- installs indexes
- installs views
- installs functions
- installs procedures
- installs triggers
- inserts seed data

---

# Running Seeds

## Basic Seed

```sql
SOURCE database/seeds/seed_basic.sql;
```

---

## Demo Seed

```sql
SOURCE database/seeds/seed_demo.sql;
```

---

## Heavy Seed

```sql
SOURCE database/seeds/seed_heavy.sql;
```

---

# Running Tests

Example:

```sql
SOURCE database/tests/performance/performance_test.sql;
```

Available test categories:

- integrity
- performance
- concurrency
- rollback
- load
- security

---

# Benchmarking

Benchmark scripts are available inside:

```text
database/scripts/
```

Includes:
- benchmark execution
- EXPLAIN analysis
- index analysis
- cleanup scripts

---

# Technologies Used

- MySQL
- SQL
- Relational Database Design
- Transaction Management
- Database Optimization
- Database Architecture Design

---

# Future Improvements

Planned improvements:

- Docker support
- CI/CD integration
- replication examples
- partitioning examples
- event scheduler automation
- advanced reporting engines
- materialized reporting strategy
- API integration examples

---

# License

This project is licensed under the MIT License.

See the LICENSE file for more details.

---

# Author

Mertcan Kayırıcı

Backend-focused developer interested in:
- database engineering
- scalable backend systems
- enterprise architecture
- transactional systems
- performance optimization
