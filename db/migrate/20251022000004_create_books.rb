class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :isbn, null: false
      t.date :published_date
      t.text :description

      t.timestamps
    end

    add_index :books, :isbn, unique: true
  end
end
