require "rails_helper"

RSpec.describe "募集の編集", type: :request do
  let(:user) { create(:user) }
  let(:recruitment) { create(:recruitment, user: user, title: "前のタイトル") }

  it "本人は、編集できる" do
    sign_in user

    patch recruitment_path(recruitment), params: { recruitment: { title: "新しいタイトル" } }
    # user でログインする

    expect(response).to redirect_to(recruitment_path(recruitment))
    expect(recruitment.reload.title).to eq "新しいタイトル"
    # タイトルを「新しいタイトル」にして送る
    # データベースのタイトルが「新しいタイトル」になっている
  end

  it "本人以外は、更新できない" do
    sign_in create(:user)

    patch recruitment_path(recruitment), params: { recruitment: { title: "新しいタイトル" } }


    expect(recruitment.reload.title).to eq "前のタイトル"
    # 別の人 create(:user) でログインする
    # 1つ目と同じように送る
    # タイトルは「前のタイトル」のまま
  end

  it "「募集中」でないと、本人でも更新できない" do
    # recruitment.pending! で「募集中」以外にする
    recruitment.pending!
    sign_in user
    # user でログインして、同じように送る
    patch recruitment_path(recruitment), params: { recruitment: { title: "新しいタイトル" } }

    expect(recruitment.reload.title).to eq "前のタイトル"
  end
  # タイトルは「前のタイトル」のまま

  it "編集ボタンは、本人にだけ表示される" do
    # ログインせずに詳細ページを開く → 「編集する」がない
    # user でログインして、もう一度開く → 「編集する」がある
    get recruitment_path(recruitment)
    expect(response.body).not_to include("編集する")

    sign_in user
    get recruitment_path(recruitment)
    expect(response.body).to include("編集する")
  end

  it "役割を追加・変更・削除できる" do
    # 役割を2つ用意する
    # 1つは名前を変え、1つは消し、1つ新しく足して送る
    # 残った役割の名前を確かめる
    sign_in user
    recruitment.update!(roles: [ build(:role, name: "変える役割"), build(:role, name: "消す役割") ])
    change_role, delete_role = recruitment.roles.to_a

    patch recruitment_path(recruitment), params: {
      recruitment: {
        roles_attributes: {
          "0" => { id: change_role.id, name: "変えた役割" },
          "1" => { id: delete_role.id, _destroy: "1" },
          "2" => { name: "足した役割" }
        }
      }
    }

    expect(recruitment.reload.roles.map(&:name)).to contain_exactly("変えた役割", "足した役割")
  end

  it "入力ミスがあると、エラーが出て、入力した内容が残る" do
    # user でログインする
    # title を空、purpose を「書き直した目的」にして送る
    # エラーの文と「書き直した目的」が画面にある
    sign_in user

    patch recruitment_path(recruitment), params: { recruitment: { title: "", purpose: "書き直した目的" } }

    expect(response).to have_http_status(:unprocessable_content)
    expect(response.body).to include("タイトルを入力してください")
    expect(response.body).to include("書き直した目的")
  end
end
