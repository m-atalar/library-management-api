class User < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :books, through: :loans

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true, inclusion: { in: %w[admin member] }
end
