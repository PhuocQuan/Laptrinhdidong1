# Fellow4U Backend

Node.js API backed by SQL Server for the Flutter app.

## Prerequisites

- SQL Server running locally
- Database already created: `Fellow4U`
- Login: `sa`
- Password: `123123`

## Setup

1. Copy `.env.example` to `.env`
2. Install dependencies:

```powershell
npm install
```

3. Apply schema and seed data:

```powershell
npm run setup-db
```

4. Start the API:

```powershell
npm start
```

Default API base URL:

```text
http://localhost:8082
```

## Main Routes

- `GET /health`
- `GET /accounts`
- `GET /accounts/:id`
- `GET /accounts/:id/journeys`
- `GET /tour_guides`
- `GET /tour_guides/:id`
- `GET /journeys`
- `GET /journeys/:id`
- `GET /featured_tours`
- `GET /notifications?accountId=1`
