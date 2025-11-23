# MoveContracts Frontend (dev)

This is a minimal React + Vite frontend to interact with the `TaskStorage` module deployed on devnet.

Quick start (requires Node.js and network access to npm):

```powershell
cd D:\MoveContracts\frontend
npm install
npm run dev
```

Open the dev server URL printed by Vite (usually `http://localhost:5173`).

Notes:
- This demo accepts a base64-encoded Ed25519 private key for a `RawSigner` (development only!).
- Prefer using a wallet or safer signer in production. Do NOT paste real mainnet keys here.
- The frontend currently exposes sample buttons for `publish_task_storage`, `create_task`, and `get_task_status` on the `TaskStorage` module. You can extend it by adding more buttons calling other Move functions.
