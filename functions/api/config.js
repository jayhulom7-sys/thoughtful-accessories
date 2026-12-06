export async function onRequestGet({ env }) {
  const supabaseUrl = env.SUPABASE_URL;
  const supabaseAnonKey = env.SUPABASE_ANON_KEY;

  if (!supabaseUrl || !supabaseAnonKey) {
    return Response.json({ error: "Supabase is not configured for this deployment." }, { status: 503 });
  }

  return Response.json(
    { supabaseUrl, supabaseAnonKey },
    { headers: { "Cache-Control": "no-store" } }
  );
}
