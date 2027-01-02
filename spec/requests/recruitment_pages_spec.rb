require "rails_helper"

RSpec.describe "募集の一覧と詳細", type: :request do
    it "ログインしていなくても、一覧が表示される" do
        recruitment = create(:recruitment)

        get recruitments_path

        expect(response).to have_http_status(:ok)
        expect(response.body).to include(recruitment.title)
    end

    it "一覧は新しい順に並ぶ" do
        create(:recruitment, title: "古い募集",  created_at: 2.days.ago)
        create(:recruitment, title: "新しい募集", created_at: 1.day.ago)

        get recruitments_path

        expect(response.body.index("新しい募集")).to be < response.body.index("古い募集")
    end
    it "11件目は2ページ目に表示される" do
    create(:recruitment, title: "一番古い募集", created_at: 1.day.ago)
    create_list(:recruitment, 10)

    get recruitments_path
    expect(response.body).not_to include("一番古い募集")

    get recruitments_path(page: 2)
    expect(response.body).to include("一番古い募集")
  end

  it "未経験OKの役割があれば、歓迎マークが表示される" do
    create(:recruitment, roles: [ build(:role, new_role_ok: true) ])

    get recruitments_path

    expect(response.body).to include("未経験の役割歓迎")
  end

  it "詳細に、役割と総時間数が表示される" do
    recruitment = create(:recruitment, roles: [ build(:role, required_hours: 10), build(:role, required_hours: 25) ])

    get recruitment_path(recruitment)

    expect(response.body).to include("フロントエンド")
    expect(response.body).to include("総時間数：35時間")
  end

  it "詳細に、招待 URL は表示されない" do
    recruitment = create(:recruitment, contact_tool: :slack, contact_url: "https://example.com/invite")

    get recruitment_path(recruitment)

    expect(response.body).to include("Slack")
    expect(response.body).not_to include("https://example.com/invite")
  end
end
