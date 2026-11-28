# Admini feladatsor-próba

Az admin kezdőoldal egy dedikált próbaútvonalra navigál: `/admin/teszt`.

A preview admin-only server route (`/api/admin/exam-preview?paperId=...`) tölti be a feladatokat és a válaszkulcsot. A kulcsot kizárólag az admin API adja vissza. A felület lehetővé teszi a numerikus, szöveges és feleletválasztós itemek tesztválaszát, valamint a mintamegoldás admini megtekintését. Képi/rajzi és összetett részpontozású itemek kézi review státuszban jelennek meg.

A preview nem hívja a tanulói válaszbeküldő RPC-t, és nem rögzít valódi attempts rekordot.
