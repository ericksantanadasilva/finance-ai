-- Backfill de segurança: nameKey nulo só existe em categoria criada pelo código
-- antigo entre a 9a e o deploy. A consulta deu 0 nulos e 0 duplicatas no
-- finance (01/12/2026).
UPDATE "Category" SET "nameKey" = lower(btrim("name")) WHERE "nameKey" IS NULL;

-- AlterTable
ALTER TABLE "Category" ALTER COLUMN "nameKey" SET NOT NULL;

-- DropIndex: a unicidade passa a ser só por (userId, nameKey)
DROP INDEX "Category_name_userId_key";
