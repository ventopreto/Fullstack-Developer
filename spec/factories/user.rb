FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "person#{n}@example.com" }
    full_name { 'joe doe' }
    password { 123456 }
    role { 0 }
  end
end
