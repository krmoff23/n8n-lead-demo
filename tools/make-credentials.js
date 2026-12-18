// Prints n8n credentials JSON built from env vars.
// Used by setup.sh inside the n8n container: the output goes straight to
// `n8n import:credentials`, which encrypts it. Secrets never touch the repo.
const env = process.env;

const creds = [
  {
    id: 'anthropicKey0001',
    name: 'Anthropic API key',
    type: 'httpHeaderAuth',
    data: { name: 'x-api-key', value: env.ANTHROPIC_API_KEY || '' },
  },
  {
    id: 'leadsPostgres001',
    name: 'Leads database',
    type: 'postgres',
    data: {
      host: 'leads-db',
      port: 5432,
      database: 'leads',
      user: 'leads',
      password: env.LEADS_DB_PASSWORD || '',
      ssl: 'disable',
    },
  },
  {
    id: 'telegramBot00001',
    name: 'Telegram bot',
    type: 'telegramApi',
    data: { accessToken: env.TELEGRAM_BOT_TOKEN || 'not-set' },
  },
];

process.stdout.write(JSON.stringify(creds));
