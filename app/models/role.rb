class Role < ApplicationRecord
  belongs_to :recruitment

  validates :name, presence: true
end
