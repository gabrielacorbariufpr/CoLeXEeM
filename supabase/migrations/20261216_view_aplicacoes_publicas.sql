-- CoLeXEeM: disponibiliza somente os códigos de aplicação para o formulário dos aprendizes.
-- Não concede leitura pública da tabela privada normativas_colexeem nem de suas respostas.

CREATE OR REPLACE VIEW public.aplicacoes_colexeem_publicas AS
SELECT DISTINCT upper(btrim(codigo_aplicacao)) AS codigo_aplicacao
FROM public.normativas_colexeem
WHERE codigo_aplicacao IS NOT NULL
  AND btrim(codigo_aplicacao) <> '';

GRANT SELECT ON public.aplicacoes_colexeem_publicas TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
