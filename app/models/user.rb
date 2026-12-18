class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :validatable

  enum :role, { customer: 0, admin: 1 }

  validates :name, presence: true
end
