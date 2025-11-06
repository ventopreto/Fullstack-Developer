# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "person#{n}@example.com" }
    full_name { 'joe doe' }
    password { 123_456 }
    role { 0 }
  end
end
