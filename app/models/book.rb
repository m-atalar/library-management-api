class Book < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :users, through: :loans
  has_and_belongs_to_many :authors
  has_and_belongs_to_many :categories

  validates :title, presence: true
  validates :isbn, presence: true, uniqueness: true

  def available?
    loans.where(status: 'borrowed').empty?
  end
end
