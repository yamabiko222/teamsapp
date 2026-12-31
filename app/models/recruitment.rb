class Recruitment < ApplicationRecord
  belongs_to :user
  has_many :roles, dependent: :destroy

  enum :status, { recruiting: 0, pending: 1, team_formed: 2, closed: 3 }
  enum :contact_tool, {
   line_open_chat: 0,
   slack: 1,
   discord: 2,
   microsoft_teams: 3,
   github: 4,
   trello: 5,
   jira: 6,
   notion: 7,
   zoom: 8,
   google_meet: 9
  }


  validates :title, :purpose, :min_members, :capacity, presence: true
  validates :min_members, numericality: { only_integer: true,
 greater_than_or_equal_to: 2 }, allow_nil: true
  validates :capacity, numericality: { only_integer: true,
 greater_than_or_equal_to: :min_members }, allow_nil: true, if: :min_members

 def total_hours
  roles.sum(:required_hours)
 end

 def new_role_welcome?
  roles.any?(&:new_role_ok)
 end
end
