# 開発・確認用のサンプルデータ（何回実行しても、データは増えない）

# 1. 管理者（環境変数があるときだけ作る）
if ENV["ADMIN_EMAIL"].present? && ENV["ADMIN_PASSWORD"].present?
  admin = User.find_or_create_by!(email: ENV["ADMIN_EMAIL"].downcase) do |user|
    user.name = "管理者"
    user.password = ENV["ADMIN_PASSWORD"]
    user.admin = true
  end

  puts "このメールアドレスは、普通のユーザーとして登録済みです。管理者にはしていません。" unless admin.admin?
end

# 2. サンプルのユーザー（本番では、誰もログインできないパスワードにする）
sample_password = Rails.env.production? ? SecureRandom.hex(32) : "password"

users = [ "たろう", "はなこ", "けんた" ].map.with_index(1) do |name, number|
  User.find_or_create_by!(email: "sample#{number}@example.com") do |user|
    user.name = name
    user.password = sample_password
  end
end

# 3. サンプルの募集（タイトル、状態、初心者歓迎、未経験OK、使う技術）
samples = [
  [ "読書記録アプリを作りませんか", :recruiting, true, true, "Ruby, Rails" ],
  [ "家計簿アプリの開発メンバー募集", :recruiting, true, false, "Ruby, Rails, Hotwire" ],
  [ "レシピ共有サイトを一緒に作ろう", :recruiting, false, true, "Rails, Tailwind CSS" ],
  [ "勉強時間を記録するアプリ", :recruiting, false, false, "Ruby, Rails" ],
  [ "旅行の計画を立てるアプリ", :recruiting, true, true, "Rails, JavaScript" ],
  [ "ペットの健康管理アプリ", :recruiting, true, false, "Ruby, Rails" ],
  [ "映画の感想を書けるサイト", :pending, true, true, "Rails, Hotwire" ],
  [ "習慣づくりを助けるアプリ", :pending, false, false, "Ruby, Rails" ],
  [ "イベントの出欠を管理するアプリ", :team_formed, true, true, "Rails, PostgreSQL" ],
  [ "英単語の暗記アプリ", :team_formed, false, true, "Rails, JavaScript" ],
  [ "地域の清掃活動を広めるサイト", :closed, true, false, "Ruby, Rails" ],
  [ "筋トレの記録アプリ", :closed, false, false, "Rails, Tailwind CSS" ]
]

samples.each.with_index(1) do |(title, status, beginner_welcome, new_role_ok, technologies), number|
  user = users[number % users.size]

  user.recruitments.find_or_create_by!(title: "【サンプル】#{title}") do |recruitment|
    recruitment.purpose = "チーム開発の流れを経験するためのサンプルの募集です。\n役割を分けて、話し合いながら作ります。"
    recruitment.status = status
    recruitment.beginner_welcome = beginner_welcome
    recruitment.min_members = 2
    recruitment.capacity = 4
    recruitment.owner_weekly_hours = 10
    recruitment.technologies = technologies
    recruitment.owner_experience = "個人でアプリを1つ作りました。"
    recruitment.owner_goal = "GitHub を使ったチーム開発を経験したいです。"
    recruitment.contact_tool = :slack
    recruitment.contact_url = "https://example.com/invite"
    recruitment.created_at = (number + 10).days.ago

    # 「募集中」でないものは、提出した日を入れる
    recruitment.submitted_at = 5.days.ago unless recruitment.recruiting?

    # 「チーム結成」と「終了」には、承認された日と結成した日も入れる
    if recruitment.team_formed? || recruitment.closed?
      recruitment.reviewed_at = 4.days.ago
      recruitment.team_formed_at = 4.days.ago
    end

    recruitment.roles.build(name: "フロントエンド", required_hours: 30, new_role_ok: new_role_ok)
    recruitment.roles.build(name: "バックエンド", required_hours: 40)
    recruitment.roles.build(name: "デザイン")
  end
end

puts "ユーザー：#{User.count}人、募集：#{Recruitment.count}件、役割：#{Role.count}件"
