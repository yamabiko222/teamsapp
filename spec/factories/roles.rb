FactoryBot.define do
  factory :role do
    recruitment
    name { "フロントエンド" }
    required_hours { 10 }
  end
end
