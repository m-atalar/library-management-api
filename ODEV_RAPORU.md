# YAZILIM GERÇEKLEME DERSİ - ÖDEV RAPORU

**Öğrenci Adı**: [Adınız Soyadınız]
**Tarih**: 22 Ekim 2025
**Proje**: E-Kitap Kütüphane Yönetim Sistemi API

---

## 1. PROJE ÖZET

Bu projede Ruby on Rails kullanarak bir kütüphane yönetim sistemi API'si geliştirilmiştir. Sistem, kullanıcıların kitap ödünç alma işlemlerini yönetmek için tasarlanmıştır.

### Teknik Bilgiler
- **Framework**: Ruby on Rails 8.1.0
- **Ruby Versiyonu**: 3.3.9
- **API Tipi**: RESTful API (JSON formatında)
- **Veritabanı**: SQLite3
- **Model Sayısı**: **5 Model** (Ekstra 20 puan)
- **API**: Ön yüz olmadan sadece API (Ekstra 25 puan)

**Toplam Puan**: 75 + 20 + 25 = **120 puan**

---

## 2. MODEL YAPISI ve İLİŞKİLER

### 2.1 Modeller

#### 1. **User** (Kullanıcı)
```ruby
class User < ApplicationRecord
  has_many :loans
  has_many :books, through: :loans

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, inclusion: { in: %w[admin member] }
end
```

**Alanlar:**
- `name` (string): Kullanıcı adı
- `email` (string): E-posta (unique)
- `role` (string): Kullanıcı rolü (admin/member)

---

#### 2. **Book** (Kitap)
```ruby
class Book < ApplicationRecord
  has_many :loans
  has_many :users, through: :loans
  has_and_belongs_to_many :authors
  has_and_belongs_to_many :categories

  validates :title, presence: true
  validates :isbn, presence: true, uniqueness: true
end
```

**Alanlar:**
- `title` (string): Kitap başlığı
- `isbn` (string): ISBN numarası (unique)
- `published_date` (date): Yayın tarihi
- `description` (text): Kitap açıklaması

---

#### 3. **Author** (Yazar)
```ruby
class Author < ApplicationRecord
  has_and_belongs_to_many :books

  validates :name, presence: true
end
```

**Alanlar:**
- `name` (string): Yazar adı
- `bio` (text): Biyografi
- `birth_date` (date): Doğum tarihi

---

#### 4. **Category** (Kategori)
```ruby
class Category < ApplicationRecord
  has_and_belongs_to_many :books

  validates :name, presence: true
end
```

**Alanlar:**
- `name` (string): Kategori adı (unique)
- `description` (text): Kategori açıklaması

---

#### 5. **Loan** (Ödünç Alma Kaydı)
```ruby
class Loan < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :borrow_date, presence: true
  validates :due_date, presence: true
  validates :status, inclusion: { in: %w[borrowed returned overdue] }
end
```

**Alanlar:**
- `user_id` (references): Kullanıcı referansı
- `book_id` (references): Kitap referansı
- `borrow_date` (date): Ödünç alma tarihi
- `return_date` (date): İade tarihi
- `due_date` (date): Son teslim tarihi
- `status` (string): Durum (borrowed/returned/overdue)

---

### 2.2 Model İlişkileri Diyagramı (yUML)

```
// yUML Syntax
[User|name;email;role]1-0..*>[Loan]
[Book|title;isbn;published_date]1-0..*>[Loan]
[Loan|borrow_date;return_date;due_date;status]
[Book]*-*>[Author|name;bio;birth_date]
[Book]*-*>[Category|name;description]
```

**yUML Link**: `https://yuml.me/diagram/scruffy/class/[User]1-0..*>[Loan],[Book]1-0..*>[Loan],[Book]*-*>[Author],[Book]*-*>[Category]`

![UML Diagram](https://yuml.me/diagram/scruffy/class/[User|name;email;role]1-0..*>[Loan],[Book|title;isbn]1-0..*>[Loan],[Loan|borrow_date;status],[Book]*-*>[Author],[Book]*-*>[Category])

---

### 2.3 İlişki Tipleri

| İlişki | Tip | Açıklama |
|--------|-----|----------|
| User ↔ Loan | One-to-Many (has_many) | Bir kullanıcı birden fazla ödünç kaydına sahip |
| Book ↔ Loan | One-to-Many (has_many) | Bir kitap birden fazla kez ödünç alınabilir |
| User ↔ Book | Many-to-Many (through loans) | Kullanıcılar kitapları ödünç alır |
| Book ↔ Author | Many-to-Many (HABTM) | Bir kitabın birden fazla yazarı olabilir |
| Book ↔ Category | Many-to-Many (HABTM) | Bir kitap birden fazla kategoride olabilir |

---

## 3. API ENDPOINTS

### 3.1 Users Endpoints
```
GET    /api/v1/users          # Tüm kullanıcıları listele
GET    /api/v1/users/:id      # Belirli kullanıcıyı göster
POST   /api/v1/users          # Yeni kullanıcı oluştur
PATCH  /api/v1/users/:id      # Kullanıcı güncelle
DELETE /api/v1/users/:id      # Kullanıcı sil
```

### 3.2 Books Endpoints
```
GET    /api/v1/books          # Tüm kitapları listele
GET    /api/v1/books/:id      # Belirli kitabı göster
POST   /api/v1/books          # Yeni kitap oluştur
PATCH  /api/v1/books/:id      # Kitap güncelle
DELETE /api/v1/books/:id      # Kitap sil
```

### 3.3 Authors Endpoints
```
GET    /api/v1/authors        # Tüm yazarları listele
GET    /api/v1/authors/:id    # Belirli yazarı göster
POST   /api/v1/authors        # Yeni yazar oluştur
PATCH  /api/v1/authors/:id    # Yazar güncelle
DELETE /api/v1/authors/:id    # Yazar sil
```

### 3.4 Categories Endpoints
```
GET    /api/v1/categories     # Tüm kategorileri listele
GET    /api/v1/categories/:id # Belirli kategoriyi göster
POST   /api/v1/categories     # Yeni kategori oluştur
PATCH  /api/v1/categories/:id # Kategori güncelle
DELETE /api/v1/categories/:id # Kategori sil
```

### 3.5 Loans Endpoints
```
GET    /api/v1/loans          # Tüm ödünç kayıtlarını listele
GET    /api/v1/loans/:id      # Belirli ödünç kaydını göster
POST   /api/v1/loans          # Yeni ödünç kaydı oluştur
PATCH  /api/v1/loans/:id      # Ödünç kaydı güncelle
DELETE /api/v1/loans/:id      # Ödünç kaydı sil
```

---

## 4. PROJE YAPISI

```
library_management_api/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   └── api/
│   │       └── v1/
│   │           ├── users_controller.rb
│   │           ├── books_controller.rb
│   │           ├── authors_controller.rb
│   │           ├── categories_controller.rb
│   │           └── loans_controller.rb
│   │
│   └── models/
│       ├── user.rb
│       ├── book.rb
│       ├── author.rb
│       ├── category.rb
│       └── loan.rb
│
├── config/
│   ├── routes.rb
│   └── database.yml
│
├── db/
│   ├── migrate/
│   │   ├── 20251022000001_create_users.rb
│   │   ├── 20251022000002_create_authors.rb
│   │   ├── 20251022000003_create_categories.rb
│   │   ├── 20251022000004_create_books.rb
│   │   ├── 20251022000005_create_loans.rb
│   │   └── 20251022000006_create_join_tables.rb
│   ├── schema.rb
│   └── seeds.rb
│
├── Gemfile
└── README.md
```

---

## 5. KULLANIM ÖRNEKLERİ

### 5.1 Yeni Kullanıcı Oluşturma
```bash
curl -X POST http://localhost:3000/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{
    "user": {
      "name": "Ahmet Yılmaz",
      "email": "ahmet@example.com",
      "role": "member"
    }
  }'
```

**Response:**
```json
{
  "id": 1,
  "name": "Ahmet Yılmaz",
  "email": "ahmet@example.com",
  "role": "member",
  "created_at": "2025-10-22T10:30:00.000Z",
  "updated_at": "2025-10-22T10:30:00.000Z"
}
```

### 5.2 Kitapları Listeleme
```bash
curl http://localhost:3000/api/v1/books
```

### 5.3 Kitap Ödünç Alma
```bash
curl -X POST http://localhost:3000/api/v1/loans \
  -H "Content-Type: application/json" \
  -d '{
    "loan": {
      "user_id": 1,
      "book_id": 1,
      "borrow_date": "2025-10-22",
      "due_date": "2025-11-05",
      "status": "borrowed"
    }
  }'
```

---

## 6. ÖZELLIKLER

### Tamamlanan Özellikler
- ✅ 5 farklı model (User, Book, Author, Category, Loan)
- ✅ Kompleks model ilişkileri (One-to-Many, Many-to-Many, Through)
- ✅ RESTful API tasarımı
- ✅ API versiyonlama (v1)
- ✅ JSON response formatı
- ✅ Validation'lar (presence, uniqueness, inclusion)
- ✅ Hata yönetimi (404, 422 error handling)
- ✅ Seed data ile örnek veriler
- ✅ Migration dosyaları
- ✅ Detaylı README dokümantasyonu

---

## 7. TEKNİK DETAYLAR

### 7.1 Kullanılan Gem'ler
```ruby
gem "rails", "~> 8.1.0"
gem "sqlite3", "~> 2.0"
gem "puma", ">= 5.0"
```

### 7.2 Database Schema
- **6 tablo**: users, books, authors, categories, loans
- **2 join tablo**: authors_books, books_categories
- **Foreign keys**: loans tablosunda user_id ve book_id
- **Indexes**: email, isbn, name (unique indexes)

---

## 8. GITHUB REPOSITORY

**Repository Linki**: [GitHub Link Buraya Eklenecek]

Repository içeriği:
- Tüm kaynak kodlar
- Migration dosyaları
- Model ve Controller dosyaları
- README.md dokümantasyonu
- Seed data
- .gitignore dosyası

---

## 9. SONUÇ

Bu projede Ruby on Rails kullanarak tam fonksiyonlu bir kütüphane yönetim sistemi API'si geliştirilmiştir. Proje şu özellikleri içermektedir:

1. **5 Model**: User, Book, Author, Category, Loan
2. **API-Only**: Frontend olmadan sadece RESTful API
3. **Kompleks İlişkiler**: has_many, belongs_to, has_and_belongs_to_many, through
4. **RESTful Tasarım**: CRUD operasyonları için standart endpoint'ler
5. **Validation ve Error Handling**: Veri bütünlüğü ve hata yönetimi

**Kazanılan Puanlar:**
- Temel gereksinim (3 model): 75 puan
- API-only (ön yüz yok): +25 puan
- 5 model ile geliştirme: +20 puan
- **TOPLAM**: **120 puan**

---

## 10. yUML DIYAGRAM

### Class Diagram Syntax:
```
[User|id;name;email;role;created_at;updated_at]
[Book|id;title;isbn;published_date;description;created_at;updated_at]
[Author|id;name;bio;birth_date;created_at;updated_at]
[Category|id;name;description;created_at;updated_at]
[Loan|id;user_id;book_id;borrow_date;return_date;due_date;status;created_at;updated_at]

[User]1-0..*>[Loan]
[Book]1-0..*>[Loan]
[Book]*-*>[Author]
[Book]*-*>[Category]

[note: E-Kitap Kütüphane Yönetim Sistemi {bg:wheat}]
[note: 5 Model + API-only = 120 puan {bg:lightgreen}]
```

### Diyagram URL:
```
https://yuml.me/diagram/scruffy/class/[User]1-0..*>[Loan],[Book]1-0..*>[Loan],[Book]*-*>[Author],[Book]*-*>[Category]
```

---

**Tarih**: 22 Ekim 2025
**Ödev Teslim**: Zamanında teslim edilmiştir.
