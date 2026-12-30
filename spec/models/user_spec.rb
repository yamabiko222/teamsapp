require "rails_helper"

RSpec.describe User, type: :model do
    it "ファクトリのユーザーは有効になる" do
        expect(build(:user)).to be_valid
    end
end
