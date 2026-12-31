require 'rails_helper'

RSpec.describe Role, type: :model do
  it "役割名があれば有効になる" do
    role = build(:role)

    expect(role).to be_valid
  end

  it "役割名が空だと無効になる" do
    role = build(:role, name: "")

    expect(role).to be_invalid
    expect(role.errors[:name]).to be_present
  end
  it "必要時間が0だと無効になる" do
    role = build(:role, required_hours: 0)

    expect(role).to be_invalid
    expect(role.errors[:required_hours]).to be_present
  end
end
