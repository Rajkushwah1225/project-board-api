FactoryBot.define do
  factory :project do
    title { "Trello Clone" }
    description { "Project Description" }
    association :user
  end
end
