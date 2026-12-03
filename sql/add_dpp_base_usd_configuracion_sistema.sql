-- Agrega base configurable para DPP (Ley de Pensiones) en configuración del sistema.
-- DPP dashboard: 9% * dpp_base_usd * tasa_bcv_del_dia

ALTER TABLE public.configuracion_sistema
ADD COLUMN IF NOT EXISTS dpp_base_usd numeric(12,2) NOT NULL DEFAULT 240;

COMMENT ON COLUMN public.configuracion_sistema.dpp_base_usd IS
'Base mensual en USD para DPP Ley de Pensiones. El dashboard calcula 9% * dpp_base_usd * tasa BCV.';