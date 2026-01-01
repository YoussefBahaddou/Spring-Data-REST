$projectPath = "C:\DEV\Lechgar\DrissLechgarRepo\SeleniumScripts\downloads\TP-11 ( id 165 )\TP-11-Spring-Data-REST-main"
$srcMainJava = "$projectPath\src\main\java"
$oldPackagePath = "$srcMainJava\ma\rest\tp11_spring_data_rest"
$newPackagePath = "$srcMainJava\com\youssef\spring\data\rest"

# 1. Create New Package Structure
New-Item -ItemType Directory -Force -Path "$newPackagePath\model\enums" | Out-Null
New-Item -ItemType Directory -Force -Path "$newPackagePath\repository" | Out-Null
New-Item -ItemType Directory -Force -Path "$newPackagePath\projection" | Out-Null

# 2. Move and Rename Files
# Main App
if (Test-Path "$oldPackagePath\Tp11SpringDataRestApplication.java") {
    Move-Item "$oldPackagePath\Tp11SpringDataRestApplication.java" "$newPackagePath\BankServiceApplication.java" -Force
}

# Enums
if (Test-Path "$oldPackagePath\TypeCompte.java") {
    Move-Item "$oldPackagePath\TypeCompte.java" "$newPackagePath\model\enums\AccountType.java" -Force
}

# Entities
if (Test-Path "$oldPackagePath\entities\Compte.java") {
    Move-Item "$oldPackagePath\entities\Compte.java" "$newPackagePath\model\BankAccount.java" -Force
}
if (Test-Path "$oldPackagePath\entities\Client.java") {
    Move-Item "$oldPackagePath\entities\Client.java" "$newPackagePath\model\Customer.java" -Force
}

# Repositories
if (Test-Path "$oldPackagePath\repositories\CompteRepository.java") {
    Move-Item "$oldPackagePath\repositories\CompteRepository.java" "$newPackagePath\repository\BankAccountRepository.java" -Force
}
if (Test-Path "$oldPackagePath\repositories\ClientRepository.java") {
    Move-Item "$oldPackagePath\repositories\ClientRepository.java" "$newPackagePath\repository\CustomerRepository.java" -Force
}

# Projections
if (Test-Path "$oldPackagePath\ClientProjection.java") {
    Move-Item "$oldPackagePath\ClientProjection.java" "$newPackagePath\projection\CustomerDetailView.java" -Force
}

# 3. Remove Old Directories
Remove-Item "$srcMainJava\ma" -Recurse -Force -ErrorAction SilentlyContinue

# 4. Content Replacement
$filesToUpdate = Get-ChildItem -Path "$newPackagePath" -Recurse -Filter "*.java"

foreach ($file in $filesToUpdate) {
    $content = Get-Content $file.FullName -Raw

    # Package Declarations
    $content = $content -replace "package ma.rest.tp11_spring_data_rest;", "package com.youssef.spring.data.rest;"
    $content = $content -replace "package ma.rest.tp11_spring_data_rest.entities;", "package com.youssef.spring.data.rest.model;"
    $content = $content -replace "package ma.rest.tp11_spring_data_rest.repositories;", "package com.youssef.spring.data.rest.repository;"

    # Imports
    $content = $content -replace "import ma.rest.tp11_spring_data_rest.entities.*;", "import com.youssef.spring.data.rest.model.*;"
    $content = $content -replace "import ma.rest.tp11_spring_data_rest.entities.Compte;", "import com.youssef.spring.data.rest.model.BankAccount;"
    $content = $content -replace "import ma.rest.tp11_spring_data_rest.entities.Client;", "import com.youssef.spring.data.rest.model.Customer;"
    $content = $content -replace "import ma.rest.tp11_spring_data_rest.TypeCompte;", "import com.youssef.spring.data.rest.model.enums.AccountType;"

    # Class & Variable Names
    $content = $content -replace "Tp11SpringDataRestApplication", "BankServiceApplication"
    $content = $content -replace "TypeCompte", "AccountType"
    $content = $content -replace "CompteRepository", "BankAccountRepository"
    $content = $content -replace "ClientRepository", "CustomerRepository"
    $content = $content -replace "ClientProjection", "CustomerDetailView"
    
    $content = $content -replace "Compte", "BankAccount"
    $content = $content -replace "Client", "Customer"
    
    # Enum Values & Fields (Modernization)
    $content = $content -replace "COURANT", "CHECKING"
    $content = $content -replace "EPARGNE", "SAVINGS"
    
    # Variables (French -> English)
    $content = $content -replace "solde", "balance"
    $content = $content -replace "dateCreation", "creationDate"
    $content = $content -replace "nom", "name"
    $content = $content -replace "email", "emailAddress" # Clarification

    Set-Content -Path $file.FullName -Value $content
}

# 5. Update POM
$pomPath = "$projectPath\pom.xml"
if (Test-Path $pomPath) {
    (Get-Content $pomPath) -replace "ma.rest", "com.youssef" `
                           -replace "TP11_Spring_Data_REST", "bank-account-service" `
                           -replace "<name>.*</name>", "<name>Bank Account Service</name>" | Set-Content $pomPath
}

# 6. Create README
$readmeContent = "# Bank Account Service (Spring Data REST)

## Overview
A backend service exposing a REST API for bank account management using Spring Data REST.
Refactored by **Youssef Bahaddou**.

## Features
- **Auto-generated REST API**: Uses Spring Data REST to expose HATEOAS endpoints.
- **Projections**: Custom views for Data (e.g., CustomerDetailView).
- **H2 Database**: In-memory persistence.

## Endpoints (Hal Browser)
- \`/bankAccounts\`: Manage bank accounts.
- \`/customers\`: Manage customers.

## Build & Run
\`\`\`bash
mvn spring-boot:run
\`\`\`

## Author
Youssef Bahaddou
"
Set-Content -Path "$projectPath\README.md" -Value $readmeContent

# 7. Update Application Properties (Ensure English config)
$propPath = "$projectPath\src\main\resources\application.properties"
if (Test-Path $propPath) {
    Set-Content -Path $propPath -Value "server.port=8082`nspring.datasource.url=jdbc:h2:mem:bankdb`nspring.h2.console.enabled=true"
}

Write-Host "TP-11 Refactoring Complete!"
