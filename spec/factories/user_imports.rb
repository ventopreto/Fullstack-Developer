FactoryBot.define do
  factory :user_import do
    after(:build) do |user_import|
      user_import.file.attach(
        io: File.open(Rails.root.join('spec', 'fixtures', 'files', 'users.csv')),
        filename: 'users.csv',
        content_type: 'text/csv'
      )
    end
  end
end
