# Supabase setup

1. Create a Supabase project and run [`schema.sql`](./schema.sql) in its SQL Editor.
2. Run [`batch-1-products.sql`](./batch-1-products.sql) once to load the 16 text-only products with blank prices and image placeholders. Re-running it resets their prices and photos to blank.
3. In **Authentication → Users**, invite each marketing team member. Copy their user UUID, then add only approved users:

   ```sql
   insert into public.admin_users (user_id)
   values ('AUTH_USER_UUID');
   ```

4. In Cloudflare Pages, deploy this repository with the project root as the build output directory. Add these runtime variables under **Settings → Variables and Secrets**:

   - `SUPABASE_URL`: the project URL
   - `SUPABASE_ANON_KEY`: the project's publishable/anon key

   Do not use a Supabase `service_role` key. The browser-visible key is restricted by the row-level security policies in `schema.sql`.

5. Open `/admin/` and sign in with an invited marketing account. Accounts not listed in `public.admin_users` cannot access product records or upload photos.

The `product-images` bucket is public-read so storefront visitors can see product photos. Upload, update, and delete operations are restricted to approved admins by Storage policies.
