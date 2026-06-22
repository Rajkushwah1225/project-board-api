FactoryBot.define do
  factory :user do
    name { "Raj" }
    sequence(:email) { |n| "raj#{n}@test.com" }
    password { "password123" }
    password_confirmation { "password123" }
  end
end
