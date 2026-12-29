/** A Supabase egyszerre legfeljebb 1000 sort ad, ezért lapozva kér le mindent. */
export async function fetchAll<T>(query: (from: number, to: number) => PromiseLike<{ data: unknown; error: { message: string; code?: string } | null }>) {
  const rows: T[] = [];
  for (let from = 0; from < 100_000; from += 1000) {
    const { data, error } = await query(from, from + 999);
    if (error) throw new Error(error.message);
    rows.push(...((data ?? []) as T[]));
    if (((data ?? []) as T[]).length < 1000) break;
  }
  return rows;
}
