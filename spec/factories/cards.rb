FactoryBot.define do
  factory :card do
    title { "Setup JWT" }
    description { "Implement Authentication" }
    position { 1 }

    association :list
    association :assigned_user, factory: :user
  end
end
