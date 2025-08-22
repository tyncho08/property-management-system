# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Commands

### Frontend (Angular 7)
```bash
npm install          # Install dependencies
ng serve             # Start dev server (http://localhost:4200)
ng build             # Build for development
ng build --prod      # Build for production
ng test              # Run unit tests with Karma/Jasmine
ng lint              # Run TSLint code analysis
ng e2e               # Run end-to-end tests with Protractor
```

### Backend (ASP.NET Core)
```bash
cd PropertyManagementAPI/PropertyManagementAPI
dotnet run           # Start API server (http://localhost:5000)
dotnet build         # Build the project
dotnet restore       # Restore NuGet packages
```

### Complete System
```bash
./start.sh           # Automated startup script for both frontend and backend
```

## Architecture Overview

This is a property management system with Angular 7 frontend and ASP.NET Core 2.1 backend using SQLite database.

### Frontend Structure
- `/src/app/components/` - Feature components (home, apartments list/detail/add)
- `/src/app/dialogs/` - Modal dialogs for CRUD operations
- `/src/app/services/` - HTTP services for API communication
- `/src/app/models/` - TypeScript interfaces
- `/src/app/pipes/` - Custom filtering pipes (price, address, rooms)

### Backend Structure
- `/PropertyManagementAPI/Controllers/` - API controllers (Apartments, Buyers)
- `/PropertyManagementAPI/Entities/` - Entity models and DbContext
- `/PropertyManagementAPI/Models/` - DTOs for API communication
- `/PropertyManagementAPI/Services/` - Repository pattern implementations

### Key Technologies
- **Frontend**: Angular 7, Angular Material, Bootstrap, TypeScript, RxJS
- **Backend**: ASP.NET Core 2.1, Entity Framework Core, SQLite
- **Database**: SQLite with automatic seeding via `DbContextExtensions.EnsureSeedDataForContext()`

## Database Management

The SQLite database (`PropertyInfoDB.db`) is automatically created when the API starts. To reinitialize:
1. Delete the `PropertyInfoDB.db` file
2. Run the API project - it will recreate with dummy data

## API Endpoints

- `GET /api/apartments` - Get all apartments with filtering/pagination
- `POST /api/apartments` - Create new apartment
- `PUT /api/apartments/{id}` - Update apartment
- `DELETE /api/apartments/{id}` - Delete apartment
- `GET/POST /api/buyers` - Buyer management
- `POST /api/apartments/{id}/buy` - Purchase apartment

## Environment Configuration

- Frontend runs on http://localhost:4200
- Backend API runs on http://localhost:5000 (or https://localhost:5001)
- CORS is configured to allow all origins in development
- Environment configs in `/src/environments/`

## Code Patterns

- Repository pattern in backend services
- Angular Material components for UI
- RxJS observables for HTTP communication
- Entity Framework Code First approach
- AutoMapper for object mapping between entities and DTOs