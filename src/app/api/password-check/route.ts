import { NextResponse, type NextRequest } from "next/server";

// A szerver kérdezi le a listát, így a felhasználó IP-címe nem jut el harmadik félhez,
// és a CSP-t sem kell lazítani. Csak a lenyomat 5 karakteres eleje érkezik ide.
export async function GET(request: NextRequest) {
  const prefix = request.nextUrl.searchParams.get("prefix") ?? "";
  if (!/^[0-9A-F]{5}$/.test(prefix)) {
    return NextResponse.json({ error: "Hibás kérés." }, { status: 400 });
  }
  try {
    const response = await fetch(`https://api.pwnedpasswords.com/range/${prefix}`, {
      signal: AbortSignal.timeout(3000),
      cache: "no-store"
    });
    if (!response.ok) return new NextResponse(null, { status: 502 });
    return new NextResponse(await response.text(), {
      headers: { "Content-Type": "text/plain; charset=utf-8", "Cache-Control": "no-store" }
    });
  } catch {
    return new NextResponse(null, { status: 502 });
  }
}
