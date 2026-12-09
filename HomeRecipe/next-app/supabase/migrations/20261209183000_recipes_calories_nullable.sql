-- Manual recipes can be saved without a calorie count.
-- recipe_nutrition.energy_kcal remains the canonical value when it exists.
ALTER TABLE public.recipes
  ALTER COLUMN calories DROP NOT NULL;

COMMENT ON COLUMN public.recipes.calories IS
  'Legacy display kcal. Null means unknown. Canonical totals live in recipe_nutrition.energy_kcal.';
