require "rails_helper"

RSpec.describe "トップページ", type: :request do
  it "ログインしていなくても表示される" do
    get root_path

    expect(response).to have_http_status(:ok)
  end

  it "ログインすると名前が表示される" do
    user = create(:user)
    sign_in user

    get root_path

    expect(response.body).to include("#{user.name} さん")
  end
end
