FactoryBot.define do
  factory :recruitment do
    user
    title { "チーム開発のメンバー募集" }
    purpose { "チーム開発を経験したい" }
    min_members { 2 }
    capacity { 5 }
  end
end
