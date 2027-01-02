require "rails_helper"

RSpec.describe "サンプルデータ" do
  it "2回実行しても、データが増えない" do
    Rails.application.load_seed

    expect { Rails.application.load_seed }.not_to change { [ User.count, Recruitment.count, Role.count ] }
  end

  it "4つの状態の募集がそろう" do
    Rails.application.load_seed

    expect(Recruitment.recruiting).to be_present
    expect(Recruitment.pending).to be_present
    expect(Recruitment.team_formed).to be_present
    expect(Recruitment.closed).to be_present
  end
end
