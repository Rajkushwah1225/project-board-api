class Card < ApplicationRecord
  belongs_to :list
  belongs_to :assigned_user,
             class_name: "User",
             optional: true

  has_many_attached :files

  validates :title, presence: true, length: { minimum: 1, maximum: 255 }
  validates :list, presence: true
  validates :description, length: { maximum: 2000 }, allow_blank: true
  validates :due_date, comparison: { greater_than_or_equal_to: Date.today }, allow_nil: true
end
