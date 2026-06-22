FactoryBot.define do
  factory :list do
    title { "Todo" }
    position { 1 }
    association :board
  end
end
