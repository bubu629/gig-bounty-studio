CREATE TABLE IF NOT EXISTS gig_users (
  tg_id TEXT PRIMARY KEY,
  username TEXT DEFAULT '',
  display_name TEXT NOT NULL,
  ton_wallet TEXT DEFAULT '',
  balance_usdt REAL DEFAULT 0,
  frozen_usdt REAL DEFAULT 0,
  deposit_balance REAL DEFAULT 0,
  withdrawable_balance REAL DEFAULT 0,
  employer_score REAL DEFAULT 5.0,
  employer_count INTEGER DEFAULT 0,
  worker_score REAL DEFAULT 5.0,
  worker_count INTEGER DEFAULT 0,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS gig_tasks (
  id TEXT PRIMARY KEY,
  mode TEXT NOT NULL,
  category TEXT NOT NULL,
  title TEXT NOT NULL,
  reward_usdt REAL NOT NULL,
  fee_rate REAL DEFAULT 0.10,
  escrowed INTEGER DEFAULT 0,
  escrow_tx TEXT DEFAULT '',
  deadline TEXT DEFAULT '',
  location TEXT DEFAULT '',
  description TEXT NOT NULL,
  status TEXT DEFAULT 'OPEN',
  employer_id TEXT NOT NULL,
  worker_id TEXT DEFAULT '',
  delivery_note TEXT DEFAULT '',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS gig_reviews (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  task_id TEXT NOT NULL,
  kind TEXT NOT NULL,
  reviewer_id TEXT NOT NULL,
  reviewer_name TEXT NOT NULL,
  target_id TEXT NOT NULL,
  stars INTEGER NOT NULL,
  tags TEXT DEFAULT '',
  comment TEXT DEFAULT '',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS gig_deposits (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_no TEXT NOT NULL UNIQUE,
  tg_id TEXT NOT NULL,
  username TEXT DEFAULT '',
  network TEXT NOT NULL,
  deposit_address TEXT NOT NULL,
  base_amount REAL NOT NULL,
  exact_amount REAL NOT NULL,
  status TEXT NOT NULL DEFAULT 'PENDING',
  tx_hash TEXT DEFAULT '',
  expires_at INTEGER NOT NULL,
  paid_at INTEGER,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_gig_deposits_match
  ON gig_deposits (network, deposit_address, exact_amount, status, expires_at);

CREATE INDEX IF NOT EXISTS idx_gig_deposits_tg_id
  ON gig_deposits (tg_id, id DESC);

CREATE TABLE IF NOT EXISTS gig_withdrawals (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  tg_id TEXT NOT NULL,
  username TEXT DEFAULT '',
  network TEXT NOT NULL DEFAULT 'TRC20',
  wallet_address TEXT NOT NULL DEFAULT '',
  ton_wallet TEXT DEFAULT '',
  amount_usdt REAL NOT NULL,
  fee_usdt REAL DEFAULT 0,
  net_usdt REAL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'PENDING',
  tx_hash TEXT DEFAULT '',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  processed_at TEXT
);

CREATE INDEX IF NOT EXISTS idx_gig_withdrawals_tg_id
  ON gig_withdrawals (tg_id, id DESC);
