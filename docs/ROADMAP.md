# Fejlesztési roadmap

| Fázis | Tartalom | Kimenet |
|---|---|---|
| 0 | Termék és adatmodell | Egy admin és önálló felhasználói fiókok |
| 1 | Auth, szerepkörök, RLS | Regisztráció, admin és user fiókok |
| 2 | Előfizetés és ingyenes hozzáférés | Három kategória, Stripe és admin grant |
| 3 | Feladatbank és témakörök | Hozzáférés alapján szűrt feladatok |
| 4 | Feladatmegoldás és értékelés | Mentett próbálkozások, visszajelzés |
| 5 | Vizsgaszimuláció | Időzített teljes vizsga |
| 6 | Admin tartalomkezelés | PDF/web import, review, publikálás |
| 7 | Eredmények és statisztikák | Felhasználói fejlődési nézet |
| 8 | Élesítés | Monitoring, jogi és biztonsági audit |

## Következő konkrét sprint

1. A két új fogyasztói Supabase-migráció alkalmazása és ellenőrzése.
2. Admin felhasználómeghívás és ingyenes kategória-hozzáférés végpontjainak tesztelése.
3. Stripe havi, háromhavi és egyszeri fizetési folyamatának tesztelése.
4. RLS teszt: a felhasználó csak a saját hozzáférési kategóriájának feladatait érheti el.
5. Feladatmegoldás, vizsgaszimuláció és saját eredmények végponttól végpontig történő tesztelése.
6. Typecheck, lint, build és reszponzív böngészős ellenőrzés.
