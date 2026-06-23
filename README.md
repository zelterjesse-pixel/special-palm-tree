# Florida Wholesale Lead Finder

This project contains a backend API and a React Native mobile app for finding Florida real estate wholesale leads.

## Backend

Path: `backend`

1. `npm install`
2. `npm run dev`
3. API endpoints:
   - `GET /api/leads` - list leads with optional query `city`, `county`, `status`, `minScore`, `maxPrice`
   - `POST /api/leads` - create a lead
   - `GET /api/leads/score` - get scored leads

## Mobile App

Path: `mobile`

1. `npm install`
2. `npm start`
3. Use Expo to run on Android, iOS, or web.

## Notes

- The demo backend uses SQLite in memory by default.
- Add a real MLS integration and a persistent database for production.
- Configure `API_URL` in `mobile/App.js` to point to your backend.
