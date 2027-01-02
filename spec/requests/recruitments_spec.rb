require "rails_helper"

RSpec.describe "募集の投稿", type: :request do
  let(:valid_params) do
    {
      title: "チーム開発のメンバー募集",
      purpose: "チーム開発を経験したい",
      min_members: 2,
      capacity: 5,
      roles_attributes: { "0" => { name: "フロントエンド", required_hours: 10 } }
    }
  end
  it "ログインしていないと、投稿画面を開けない" do
    get new_recruitment_path

    expect(response).to redirect_to(new_user_session_path)
  end

    it "ログインしていないと、投稿できない" do
    expect {
      post recruitments_path, params: { recruitment: valid_params }
    }.not_to change(Recruitment, :count)

    expect(response).to redirect_to(new_user_session_path)
  end
  it "ログインしていると、投稿画面を開ける" do
    sign_in create(:user)

    get new_recruitment_path

    expect(response).to have_http_status(:ok)
  end
    it "役割もまとめて投稿できる" do
    sign_in create(:user)

    expect {
      post recruitments_path, params: { recruitment: valid_params }
    }.to change(Recruitment, :count).by(1).and change(Role, :count).by(1)

        expect(response).to redirect_to(recruitment_path(Recruitment.last))
  end
    it "役割がないと投稿できない" do
    sign_in create(:user)

    expect {
      post recruitments_path, params: { recruitment: valid_params.except(:roles_attributes) }
    }.not_to change(Recruitment, :count)

    expect(response.body).to include("役割を入力してください")
  end
    it "入力ミスがあると、エラーが出て、入力した内容が残る" do
    sign_in create(:user)

    post recruitments_path, params: { recruitment: valid_params.merge(title: "") }

    expect(response).to have_http_status(:unprocessable_content)
    expect(response.body).to include("タイトルを入力してください")
    expect(response.body).to include("チーム開発を経験したい")
  end

  it "入力した内容が、そのまま保存される" do
    user = create(:user)
    sign_in user

    post recruitments_path, params: {
      recruitment: valid_params.merge(
        beginner_welcome: "1",
        owner_weekly_hours: 10,
        technologies: "Ruby, Rails",
        owner_experience: "個人開発",
        owner_goal: "チーム開発",
        contact_tool: "slack",
        contact_url: "https://example.com/invite",
        roles_attributes: { "0" => { name: "フロントエンド", required_hours: 10, new_role_ok: "1" } }
      )
    }

    recruitment = Recruitment.last
    expect(recruitment).to have_attributes(
      user: user,
      title: "チーム開発のメンバー募集",
      purpose: "チーム開発を経験したい",
      min_members: 2,
      capacity: 5,
      beginner_welcome: true,
      owner_weekly_hours: 10,
      technologies: "Ruby, Rails",
      owner_experience: "個人開発",
      owner_goal: "チーム開発",
      contact_tool: "slack",
      contact_url: "https://example.com/invite"
    )
    expect(recruitment.roles.first).to have_attributes(
      name: "フロントエンド",
      required_hours: 10,
      new_role_ok: true
    )
  end

  it "投稿画面に、役割の入力欄が最初から1つある" do
    sign_in create(:user)

    get new_recruitment_path

    expect(response.body).to include("recruitment[roles_attributes][0][name]")
  end
end
