-- Ingredients the user already has, shared by mobile "What can I cook?".
-- Distinct from grocery_items, where checked means bought and clear deletes the row.

CREATE TABLE IF NOT EXISTS public.pantry_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id TEXT NOT NULL,
  item_text TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX IF NOT EXISTS pantry_items_user_item_lower
  ON public.pantry_items (user_id, lower(item_text));

CREATE INDEX IF NOT EXISTS idx_pantry_items_user_id ON public.pantry_items (user_id);

ALTER TABLE public.pantry_items ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users manage own pantry_items" ON public.pantry_items;
CREATE POLICY "Users manage own pantry_items" ON public.pantry_items
  FOR ALL TO authenticated
  USING (user_id = (auth.jwt() ->> 'sub'))
  WITH CHECK (user_id = (auth.jwt() ->> 'sub'));

COMMENT ON TABLE public.pantry_items IS
  'Ingredients the user has on hand. Not a shopping list.';
