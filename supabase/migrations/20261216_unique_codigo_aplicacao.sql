-- CoLeXEeM: garante que cada código de aplicação seja único.
-- A comparação ignora diferenças entre maiúsculas/minúsculas e espaços nas extremidades.
-- Execute este arquivo no SQL Editor do projeto Supabase.

BEGIN;

DO $$
DECLARE
  duplicados TEXT;
BEGIN
  SELECT string_agg(codigo_normalizado, ', ')
    INTO duplicados
  FROM (
    SELECT upper(btrim(codigo_aplicacao)) AS codigo_normalizado
    FROM public.normativas_colexeem
    WHERE codigo_aplicacao IS NOT NULL
      AND btrim(codigo_aplicacao) <> ''
    GROUP BY upper(btrim(codigo_aplicacao))
    HAVING COUNT(*) > 1
    ORDER BY upper(btrim(codigo_aplicacao))
  ) AS encontrados;

  IF duplicados IS NOT NULL THEN
    RAISE EXCEPTION
      'Não foi possível criar a restrição: existem códigos de aplicação duplicados (considerando maiúsculas/minúsculas e espaços): %. Corrija os registros duplicados e execute novamente.',
      duplicados;
  END IF;
END $$;

CREATE UNIQUE INDEX IF NOT EXISTS normativas_colexeem_codigo_aplicacao_uidx
  ON public.normativas_colexeem (upper(btrim(codigo_aplicacao)))
  WHERE codigo_aplicacao IS NOT NULL
    AND btrim(codigo_aplicacao) <> '';

COMMIT;
