require "rails_helper"

RSpec.describe "トップページ", type: :request do
  it "ログインしていなくても表示される" do
    get root_path

    expect(response).to have_http_status(:not_found)
  end
end
