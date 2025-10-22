class Tag < ApplicationRecord
  # Associations
  has_many :article_tags, dependent: :destroy
  has_many :articles, through: :article_tags

  # Validations
  validates :name, presence: true, uniqueness: true
end

