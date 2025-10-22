class ArticleTag < ApplicationRecord
  # Associations (Join table for many-to-many relationship)
  belongs_to :article
  belongs_to :tag

  # Validations
  validates :article_id, presence: true
  validates :tag_id, presence: true
  validates :article_id, uniqueness: { scope: :tag_id }
end

