class Category < ApplicationRecord
  # Associations
  has_many :articles, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
end

