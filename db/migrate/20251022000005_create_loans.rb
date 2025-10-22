class CreateLoans < ActiveRecord::Migration[8.1]
  def change
    create_table :loans do |t|
      t.references :user, null: false, foreign_key: true
      t.references :book, null: false, foreign_key: true
      t.date :borrow_date, null: false
      t.date :return_date
      t.date :due_date, null: false
      t.string :status, null: false, default: 'borrowed'

      t.timestamps
    end

    add_index :loans, [:user_id, :book_id]
  end
end
