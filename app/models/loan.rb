class Loan < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :borrow_date, presence: true
  validates :due_date, presence: true
  validates :status, presence: true, inclusion: { in: %w[borrowed returned overdue] }

  def overdue?
    return false if status == 'returned'
    Date.today > due_date
  end

  def returned?
    status == 'returned'
  end
end
