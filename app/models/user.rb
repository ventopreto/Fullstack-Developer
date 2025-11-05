class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  ACCEPTED_CONTENT_TYPES = ['image/png', 'image/jpeg'].freeze

  enum role: { user: 0, admin: 1 }

  has_one_attached :avatar_image

  validates :full_name, presence: true
  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :avatar_image, content_type: ACCEPTED_CONTENT_TYPES,
                           size: { less_than: 5.megabytes }
end
