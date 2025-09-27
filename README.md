# IT_park_db

Bu loyiha kichik ta'lim muassasasi uchun ma'lumotlar bazasini yaratish maqsadida tuzilgan. Baza **PostgreSQL** yordamida qurilgan va quyidagi asosiy jadvallarni o‘z ichiga oladi.

## Jadval tuzilmalari

### 1. `master`
- `id` – asosiy kalit (SERIAL)
- `subject` – fan nomi (UNIQUE)

### 2. `mentors`
- `id` – asosiy kalit
- `firstname` – o‘qituvchi ismi
- `lastname` – o‘qituvchi familiyasi
- `master_id` – fan ID-si (`master.id` ga bog‘langan)

### 3. `groups`
- `id` – asosiy kalit
- `title` – guruh nomi
- `mentor_id` – o‘qituvchi ID-si (`mentors.id` ga bog‘langan)

### 4. `students`
- `id` – asosiy kalit
- `firstname` – talabalar ismi
- `lastname` – talabalar familiyasi

### 5. `student_groups`
- `id` – asosiy kalit
- `student_id` – talaba ID-si (`students.id` ga bog‘langan)
- `group_id` – guruh ID-si (`groups.id` ga bog‘langan)
- **UNIQUE (student_id, group_id)** – bitta talaba bir guruhga faqat bir marta qo‘shilishi mumkin.

## Ma’lumotlar

### Fanlar (`master`)
- IT
- English

### Mentorlar (`mentors`)
- Azamat Tojiev (IT)
- Nodir Odilov (IT)
- Mahliyo Qalandarova (English)
- Zuhra Yaqubova (IT)
- Odilbek Matyakubov (English)

### Guruhlar (`groups`)
- TQ-IT-0901 → Azamat Tojiev
- TQ-EN-0901 → Mahliyo Qalandarova

### Talabalar (`students`)
- Bobur Ulugbekov
- Mansurbek Rajabov
- Nurali Xusinov
- Hamrozbek Subxonberdiyev
- Maksim Kuryazov
- Sayidboy Yoldoshov

### Talabalar va guruhlar (`student_groups`)
- Bobur Ulugbekov → TQ-IT-0901, TQ-EN-0901
- Nurali Xusinov → TQ-IT-0901
- Hamrozbek Subxonberdiyev → TQ-EN-0901
- Maksim Kuryazov → TQ-IT-0901
- Sayidboy Yoldoshov → TQ-EN-0901

## Ishlatish

1. PostgreSQL’da baza yarating:
   ```sql
   CREATE DATABASE university_db;
