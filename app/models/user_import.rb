class UserImport < ApplicationRecord
  has_one_attached :file

  validates :file, presence: true, content_type: 'text/csv'
end
