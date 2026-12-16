-- CoLeXEeM: função segura para listar apenas códigos de aplicação.
-- SECURITY DEFINER permite consultar os códigos sem liberar SELECT público
-- sobre a tabela privada normativas_colexeem e suas respostas.

CREATE OR REPLACE FUNCTION public.listar_aplicacoes_colexeem()
RETURNS TABLE (codigo_aplicacao text)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT DISTINCT upper(btrim(n.codigo_aplicacao))::text
  FROM public.normativas_colexeem AS n
  WHERE n.codigo_aplicacao IS NOT NULL
    AND btrim(n.codigo_aplicacao) <> ''
  ORDER BY 1;
$$;

REVOKE ALL ON FUNCTION public.listar_aplicacoes_colexeem() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.listar_aplicacoes_colexeem() TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
