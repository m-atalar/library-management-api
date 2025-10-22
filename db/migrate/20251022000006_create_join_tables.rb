class CreateJoinTables < ActiveRecord::Migration[8.1]
  def change
    # Join table for books and authors (many-to-many)
    create_join_table :authors, :books do |t|
      t.index :author_id
      t.index :book_id
    end

    # Join table for books and categories (many-to-many)
    create_join_table :books, :categories do |t|
      t.index :book_id
      t.index :category_id
    end
  end
end
