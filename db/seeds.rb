# Clear existing data
puts "Clearing existing data..."
Loan.destroy_all
Book.delete_all
Author.delete_all
Category.delete_all
User.delete_all

# Create Users
puts "Creating users..."
admin = User.create!(name: "Admin User", email: "admin@library.com", role: "admin")
member1 = User.create!(name: "Ahmet Yılmaz", email: "ahmet@example.com", role: "member")
member2 = User.create!(name: "Ayşe Demir", email: "ayse@example.com", role: "member")
member3 = User.create!(name: "Mehmet Kaya", email: "mehmet@example.com", role: "member")

# Create Authors
puts "Creating authors..."
orhan_pamuk = Author.create!(
  name: "Orhan Pamuk",
  bio: "Turkish novelist and recipient of the 2006 Nobel Prize in Literature",
  birth_date: Date.new(1952, 6, 7)
)

elif_shafak = Author.create!(
  name: "Elif Şafak",
  bio: "Turkish-British novelist and women's rights activist",
  birth_date: Date.new(1971, 10, 25)
)

yasar_kemal = Author.create!(
  name: "Yaşar Kemal",
  bio: "Turkish writer and novelist, best known for his novel Ince Memed",
  birth_date: Date.new(1923, 10, 6)
)

# Create Categories
puts "Creating categories..."
fiction = Category.create!(name: "Fiction", description: "Literary fiction and novels")
history = Category.create!(name: "History", description: "Historical books and narratives")
philosophy = Category.create!(name: "Philosophy", description: "Philosophical works and essays")
turkish_lit = Category.create!(name: "Turkish Literature", description: "Works by Turkish authors")

# Create Books
puts "Creating books..."
book1 = Book.create!(
  title: "My Name is Red",
  isbn: "978-0375706851",
  published_date: Date.new(1998, 1, 1),
  description: "A novel set in 16th century Istanbul about Ottoman miniaturists"
)
book1.authors << orhan_pamuk
book1.categories << [fiction, turkish_lit, history]

book2 = Book.create!(
  title: "The Bastard of Istanbul",
  isbn: "978-0143112716",
  published_date: Date.new(2006, 3, 21),
  description: "A novel exploring Turkish and Armenian family histories"
)
book2.authors << elif_shafak
book2.categories << [fiction, turkish_lit]

book3 = Book.create!(
  title: "Memed, My Hawk",
  isbn: "978-1590173039",
  published_date: Date.new(1955, 1, 1),
  description: "Epic tale of a young boy who becomes a legendary bandit"
)
book3.authors << yasar_kemal
book3.categories << [fiction, turkish_lit]

book4 = Book.create!(
  title: "Snow",
  isbn: "978-0375706868",
  published_date: Date.new(2002, 1, 1),
  description: "A novel about political and religious conflicts in modern Turkey"
)
book4.authors << orhan_pamuk
book4.categories << [fiction, turkish_lit, philosophy]

book5 = Book.create!(
  title: "The Forty Rules of Love",
  isbn: "978-0143118527",
  published_date: Date.new(2009, 2, 9),
  description: "A novel interweaving two love stories set centuries apart"
)
book5.authors << elif_shafak
book5.categories << [fiction, philosophy]

# Create Loans
puts "Creating loans..."
Loan.create!(
  user: member1,
  book: book1,
  borrow_date: Date.today - 10.days,
  due_date: Date.today + 4.days,
  status: "borrowed"
)

Loan.create!(
  user: member2,
  book: book3,
  borrow_date: Date.today - 5.days,
  due_date: Date.today + 9.days,
  status: "borrowed"
)

Loan.create!(
  user: member3,
  book: book2,
  borrow_date: Date.today - 20.days,
  return_date: Date.today - 5.days,
  due_date: Date.today - 6.days,
  status: "returned"
)

puts "Seed data created successfully!"
puts "#{User.count} users"
puts "#{Author.count} authors"
puts "#{Category.count} categories"
puts "#{Book.count} books"
puts "#{Loan.count} loans"
