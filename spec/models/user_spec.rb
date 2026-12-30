require "rails_helper"

RSpec.describe User, type: :model do
    it "名前・メールアドレス・パスワードがそろっていれば有効になる" do
        user = build(:user)

        expect(user).to be_valid
    end

    it "名前が空だと無効になる" do
        user = build(:user, name: "")

        expect(user).to be_invalid
        expect(user.errors[:name]).to be_present
    end

    it "メールアドレスが空だと無効になる" do
        user = build(:user, email: "")

        expect(user).to be_invalid
        expect(user.errors[:email]).to be_present
    end

    it "メールアドレスが重複していると無効になる" do
        create(:user, email: "same@example.com")
        user = build(:user, email: "same@example.com")

        expect(user).to be_invalid
        expect(user.errors[:email]).to be_present
    end

    it "パスワードが６文字より短いと無効になる" do
        user = build(:user, password: "a" * 5)
        expect(user).to be_invalid
        expect(user.errors[:password]).to be_present
    end

    it "パスワードが6文字なら有効になる" do
        user = build(:user, password: "a" * 6)

        expect(user).to be_valid
    end

    it "admin の初期値は false になる" do
        user = User.new

        expect(user.admin).to be false
    end
end
