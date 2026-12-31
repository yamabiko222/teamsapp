require 'rails_helper'

RSpec.describe Recruitment, type: :model do
  it "必須項目が揃っていれば有効になる" do
    recruitment = build(:recruitment)

    expect(recruitment).to be_valid
  end

  it "タイトルが空だと無効になる" do
    recruitment = build(:recruitment, title: "")

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:title]).to be_present
  end

  it "目的が空だと無効になる" do
    recruitment = build(:recruitment, purpose: "")

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:purpose]).to be_present
  end

  it "募集人数が空だと無効になる" do
    recruitment = build(:recruitment, capacity: nil)

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:capacity]).to be_present
  end

  it "最低稼働人数が二人なら有効になる" do
    recruitment = build(:recruitment, min_members: 2)

    expect(recruitment).to be_valid
  end

  it "最低稼働人数が空だと無効になる" do
    recruitment = build(:recruitment, min_members: nil)

    expect(recruitment). to be_invalid
    expect(recruitment.errors[:min_members]).to be_present
  end

  it "最低稼働人数が一人だと無効になる" do
    recruitment = build(:recruitment, min_members: 1)

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:min_members]).to be_present
  end

  it "募集人数が最低稼働人数より少ないと無効になる" do
    recruitment = build(:recruitment, min_members: 3, capacity: 2)

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:capacity]).to be_present
  end

  it "募集人数が最低稼働人数と同じなら有効になる" do
    recruitment = build(:recruitment, min_members: 3, capacity: 3)

    expect(recruitment).to be_valid
  end

  it "新しい募集の状態は募集中になる" do
    recruitment = Recruitment.new

    expect(recruitment).to be_recruiting
  end

  it "総時間数は役割の必要時間の合計になる" do
    recruitment = create(:recruitment)
    # 募集には、最初から10時間の役割が1つ付いている
    create(:role, recruitment: recruitment, required_hours: 20)

    expect(recruitment.total_hours).to eq 30
  end

  it "未経験のOKの役割が一つでもあれば歓迎マークが付く" do
    recruitment = create(:recruitment)
    create(:role, recruitment: recruitment, new_role_ok: false)
    create(:role, recruitment: recruitment, new_role_ok: true)

    recruitment.reload
    expect(recruitment.new_role_welcome?). to be true
  end

  it " 未経験のOKの役割がなければ歓迎マークは付かない" do
    recruitment = create(:recruitment)
    create(:role, recruitment: recruitment, new_role_ok: false)
    create(:role, recruitment: recruitment, new_role_ok: false)

    recruitment.reload
    expect(recruitment.new_role_welcome?).to be false
  end
  it "募集に役割が一つもないと無効になる" do
    recruitment = build(:recruitment, roles: [])

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:roles]).to be_present
  end

  it "招待URLがhttps// で始めれば有効になる" do
    recruitment = build(:recruitment, contact_url: "https://example.com/invite")

    expect(recruitment).to be_valid
  end
  it "招待 URL が javascript: で始まると無効になる" do
    recruitment = build(:recruitment, contact_url: "javascript:alert('XSS')")

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:contact_url]).to be_present
  end

  it "招待 URL に改行が入っていると無効になる" do
    recruitment = build(:recruitment, contact_url: "javascript:alert(1)\nhttps://example.com")

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:contact_url]).to be_present
  end

  it "募集人数が101人だと無効になる" do
    recruitment = build(:recruitment, capacity: 101)

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:capacity]).to be_present
  end

  it "開発に使える時間が169時間だと無効になる" do
    recruitment = build(:recruitment, owner_weekly_hours: 169)

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:owner_weekly_hours]).to be_present
  end

  it "一覧にない連絡ツールだと無効になる" do
    recruitment = build(:recruitment, contact_tool: "bogus")

    expect(recruitment).to be_invalid
    expect(recruitment.errors[:contact_tool]).to be_present
  end
end
