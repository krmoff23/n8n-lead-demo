CREATE TABLE leads (
  id            bigserial PRIMARY KEY,
  created_at    timestamptz NOT NULL DEFAULT now(),
  source        text        NOT NULL,          -- form | webhook
  name          text        NOT NULL,
  contact       text        NOT NULL,
  message       text        NOT NULL,
  service       text,
  urgency       text,                          -- today | this_week | later | unknown
  budget_usd    integer,
  score         text        NOT NULL,          -- hot | warm | cold | spam | review
  summary       text,
  reply_draft   text,
  ai_ok         boolean     NOT NULL,          -- false: Claude failed, a person must read it
  notified      boolean     NOT NULL DEFAULT false
);

CREATE INDEX leads_score_idx ON leads (score, created_at DESC);
