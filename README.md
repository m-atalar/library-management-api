# Library Management API

E-Kitap Kütüphane Yönetim Sistemi - Ruby on Rails API

## Proje Hakkında

Bu proje, bir kütüphane yönetim sistemi için RESTful API uygulamasıdır. Kullanıcılar, kitaplar, yazarlar, kategoriler ve ödünç alma işlemlerini yönetmek için geliştirilmiştir.

## Teknik Özellikler

- **Framework**: Ruby on Rails 8.1.0
- **Ruby Version**: 3.3.9
- **Database**: SQLite3
- **API Type**: RESTful API (JSON)
- **Architecture**: API-only Rails Application

## Model Yapısı (5 Model)

### 1. User (Kullanıcı)
- `name`: string
- `email`: string (unique)
- `role`: string (admin/member)
- **İlişkiler**:
  - has_many :loans
  - has_many :books, through: :loans

### 2. Book (Kitap)
- `title`: string
- `isbn`: string (unique)
- `published_date`: date
- `description`: text
- **İlişkiler**:
  - has_many :loans
  - has_many :users, through: :loans
  - has_and_belongs_to_many :authors
  - has_and_belongs_to_many :categories

### 3. Author (Yazar)
- `name`: string
- `bio`: text
- `birth_date`: date
- **İlişkiler**:
  - has_and_belongs_to_many :books

### 4. Category (Kategori)
- `name`: string (unique)
- `description`: text
- **İlişkiler**:
  - has_and_belongs_to_many :books

### 5. Loan (Ödünç Alma)
- `user_id`: references
- `book_id`: references
- `borrow_date`: date
- `return_date`: date
- `due_date`: date
- `status`: string (borrowed/returned/overdue)
- **İlişkiler**:
  - belongs_to :user
  - belongs_to :book

## Model İlişkileri

```
User ─┬─ has_many ──> Loan <── belongs_to ─┬─ Book
      │                                      │
      └─ has_many (through loans) ──────────┘

Book ─┬─ has_and_belongs_to_many ──> Author
      │
      └─ has_and_belongs_to_many ──> Category
```

## API Endpoints

### Users
- `GET    /api/v1/users` - Tüm kullanıcıları listele
- `GET    /api/v1/users/:id` - Belirli bir kullanıcıyı göster
- `POST   /api/v1/users` - Yeni kullanıcı oluştur
- `PATCH  /api/v1/users/:id` - Kullanıcı güncelle
- `DELETE /api/v1/users/:id` - Kullanıcı sil

### Books
- `GET    /api/v1/books` - Tüm kitapları listele
- `GET    /api/v1/books/:id` - Belirli bir kitabı göster
- `POST   /api/v1/books` - Yeni kitap oluştur
- `PATCH  /api/v1/books/:id` - Kitap güncelle
- `DELETE /api/v1/books/:id` - Kitap sil

### Authors
- `GET    /api/v1/authors` - Tüm yazarları listele
- `GET    /api/v1/authors/:id` - Belirli bir yazarı göster
- `POST   /api/v1/authors` - Yeni yazar oluştur
- `PATCH  /api/v1/authors/:id` - Yazar güncelle
- `DELETE /api/v1/authors/:id` - Yazar sil

### Categories
- `GET    /api/v1/categories` - Tüm kategorileri listele
- `GET    /api/v1/categories/:id` - Belirli bir kategoriyi göster
- `POST   /api/v1/categories` - Yeni kategori oluştur
- `PATCH  /api/v1/categories/:id` - Kategori güncelle
- `DELETE /api/v1/categories/:id` - Kategori sil

### Loans
- `GET    /api/v1/loans` - Tüm ödünç kayıtlarını listele
- `GET    /api/v1/loans/:id` - Belirli bir ödünç kaydını göster
- `POST   /api/v1/loans` - Yeni ödünç kaydı oluştur
- `PATCH  /api/v1/loans/:id` - Ödünç kaydı güncelle
- `DELETE /api/v1/loans/:id` - Ödünç kaydı sil

## Kurulum

```bash
# Repository'yi klonlayın
git clone <repository-url>
cd library_management_api

# Gem'leri yükleyin
bundle install

# Veritabanını oluşturun ve migrate edin
rails db:create
rails db:migrate

# Seed data yükleyin (opsiyonel)
rails db:seed

# Sunucuyu başlatın
rails server
```

## Kullanım Örnekleri

### Yeni Kullanıcı Oluşturma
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

### Tüm Kitapları Listeleme
```bash
curl http://localhost:3000/api/v1/books
```

### Kitap Ödünç Alma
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

## Proje Yapısı

```
app/
├── controllers/
│   └── api/
│       └── v1/
│           ├── users_controller.rb
│           ├── books_controller.rb
│           ├── authors_controller.rb
│           ├── categories_controller.rb
│           └── loans_controller.rb
├── models/
│   ├── user.rb
│   ├── book.rb
│   ├── author.rb
│   ├── category.rb
│   └── loan.rb
db/
├── migrate/
│   ├── 20251022000001_create_users.rb
│   ├── 20251022000002_create_authors.rb
│   ├── 20251022000003_create_categories.rb
│   ├── 20251022000004_create_books.rb
│   ├── 20251022000005_create_loans.rb
│   └── 20251022000006_create_join_tables.rb
├── seeds.rb
└── schema.rb
```

## Özellikler

- ✅ 5 farklı model (User, Book, Author, Category, Loan)
- ✅ Karmaşık ilişkiler (has_many, belongs_to, has_and_belongs_to_many)
- ✅ RESTful API tasarımı
- ✅ Validation'lar ve hata yönetimi
- ✅ Seed data ile örnek veriler
- ✅ JSON response formatı
- ✅ API versiyonlama (v1)

## Geliştirici

Bu proje Yazılım Gerçekleme dersi için geliştirilmiştir.

## Lisans

MIT License
