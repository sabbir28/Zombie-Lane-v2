# Online Save & Login (`features/online_save/`)

Adds a native Android **Online Save / Login** menu accessible from the launch dialog.

## Default API Endpoint
Configured in `OnlineSaveManager.smali` (`DEFAULT_BASE_URL = "https://api.sabbir28.github.io"`).
You can also change it at runtime in `SharedPreferences` (`online_save_prefs` -> `base_url`).

## Expected REST API Endpoints

1. **Login**: `POST /auth/login`
   - Request JSON: `{"username": "<user>", "password": "<pass>"}`
   - Response JSON: `{"token": "<jwt_or_session_token>"}` (HTTP 200)

2. **Cloud Save**: `POST /save`
   - Header: `Authorization: Bearer <token>`
   - Request JSON: `{"save_data": "<base64_or_json_payload>"}`
   - Response: HTTP 200

3. **Cloud Load**: `GET /save`
   - Header: `Authorization: Bearer <token>`
   - Response JSON: `{"save_data": "<base64_or_json_payload>"}` (HTTP 200)
