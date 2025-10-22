class Article < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :category
  has_many :comments, dependent: :destroy
  has_many :article_tags, dependent: :destroy
  has_many :tags, through: :article_tags

  # Validations
  validates :title, presence: true
  validates :content, presence: true
  validates :user_id, presence: true
  validates :category_id, presence: true
end

