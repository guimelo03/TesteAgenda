FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example" }
    password { "password123" }
  end
end
