class User < ApplicationRecord
  # Associations
  has_many :articles, dependent: :destroy
  has_many :comments, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password_digest, presence: true

  # Secure password
  has_secure_password
end

