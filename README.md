# Bank Account Service (Spring Data REST)

## Overview
A backend service exposing a REST API for bank account management using Spring Data REST.
Refactored by **Youssef Bahaddou**.

## Features
- **Auto-generated REST API**: Uses Spring Data REST to expose HATEOAS endpoints.
- **Projections**: Custom views for Data (e.g., CustomerDetailView).
- **H2 Database**: In-memory persistence.

## Endpoints (Hal Browser)
- \/bankAccounts\: Manage bank accounts.
- \/customers\: Manage customers.

## Build & Run
\\\ash
mvn spring-boot:run
\\\

## Author
Youssef Bahaddou

