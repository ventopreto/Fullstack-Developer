FactoryBot.define do
  factory :user do
    email { 'vento@gmail.com' }
    full_name { 'joe doe' }
    password { 123456 }
    role { 0 }
  end
end
