class User < ApplicationRecord
  devise :database_authenticatable, :validatable

  enum :role, { customer: 0, admin: 1 }

  validates :name, presence: true
end
