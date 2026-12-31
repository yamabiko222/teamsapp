class Role < ApplicationRecord
  belongs_to :recruitment

  validates :name, presence: true
  validates :required_hours, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 10000 }, allow_nil: true
end
