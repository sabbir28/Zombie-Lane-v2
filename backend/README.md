# Zombie Lane Online Save Backend (Vercel + Neon PostgreSQL)

## Deploy to Vercel

1. Create a new Vercel project pointing to the `backend/` directory (Root Directory: `backend`).
2. Add Environment Variables in Vercel Project Settings:
   - `DATABASE_URL`: your Neon PostgreSQL connection string
   - `JWT_SECRET`: a random secret string for signing auth tokens
3. Deploy. Vercel will expose:
   - `POST /auth/login`
   - `POST /save`
   - `GET /save`
4. Set your deployed Vercel URL in `features/online_save/smali/com/dchoc/compat/OnlineSaveManager.smali` (`DEFAULT_BASE_URL`).
