# sql-course-registration

Tələbələrin kurslara qeydiyyatı – Verilənlər bazası, fərdi SQL layihəsi (Payız 2026)

- **Ad, soyad:** Metin Qurbanov
- **Qrup:** M656aS
- **DBMS:** PostgreSQL 18 (pgAdmin 4)

## Fayllar

| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Hissə 1 – anomaliyalar, 1NF, 2NF, 3NF |
| `er_diagram.png` | Hissə 2 – ER diaqramı (6 cədvəl, PK/FK və əlaqələr) |
| `schema.sql` | Hissə 3 – cədvəllər və məhdudiyyətlər (PK, FK, NOT NULL, UNIQUE, CHECK) |
| `data.sql` | Hissə 4 – nümunə məlumatlar |
| `queries.sql` | Hissə 5 – Q1–Q12 sorğuları |

## Necə işlətmək

1. PostgreSQL-də boş baza yaradın, məsələn `course_registration`.
2. Faylları **bu ardıcıllıqla** işlədin:

   **`schema.sql` → `data.sql` → `queries.sql`**

   - `schema.sql` köhnə cədvəlləri silir (`DROP TABLE IF EXISTS`) və yenilərini yaradır.
   - `data.sql` cədvəlləri nümunə məlumatlarla doldurur.
   - `queries.sql` Q1–Q12 sorğularını işlədir. Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir, ona görə sondadır.

psql ilə:

```
psql -U postgres -d course_registration -f schema.sql
psql -U postgres -d course_registration -f data.sql
psql -U postgres -d course_registration -f queries.sql
```

pgAdmin ilə: bazanı seçin → Query Tool → faylı açın → F5. Bunu hər fayl üçün yuxarıdakı ardıcıllıqla edin.

Yenidən təmiz başlamaq üçün `schema.sql` və `data.sql`-i təkrar işlətmək kifayətdir.
