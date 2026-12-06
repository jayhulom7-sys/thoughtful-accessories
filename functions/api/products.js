export async function onRequestGet({ env }) {
  const supabaseUrl = env.SUPABASE_URL;
  const supabaseAnonKey = env.SUPABASE_ANON_KEY;

  if (!supabaseUrl || !supabaseAnonKey) {
    return Response.json({ error: "Supabase is not configured for this deployment." }, { status: 503 });
  }

  const endpoint = new URL("/rest/v1/products", supabaseUrl);
  endpoint.search = new URLSearchParams({
    select: "id,name_en,name_pt,category,model_number,compatible_models,image_url,regular_price,sale_price,sort_order,active",
    active: "eq.true",
    order: "sort_order.asc,id.asc"
  });

  const response = await fetch(endpoint, {
    headers: {
      apikey: supabaseAnonKey,
      Authorization: "Bearer " + supabaseAnonKey,
      Accept: "application/json"
    }
  });

  if (!response.ok) {
    console.error("Supabase product query failed with status", response.status);
    return Response.json({ error: "The product catalogue is temporarily unavailable." }, { status: 502 });
  }

  return Response.json(await response.json(), {
    headers: { "Cache-Control": "no-store" }
  });
}
