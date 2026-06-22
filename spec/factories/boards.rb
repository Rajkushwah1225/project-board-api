FactoryBot.define do
  factory :board do
    name { "Development Board" }
    association :project
  end
end
