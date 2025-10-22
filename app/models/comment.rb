class Comment < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :article

  # Validations
  validates :content, presence: true
  validates :user_id, presence: true
  validates :article_id, presence: true
end

