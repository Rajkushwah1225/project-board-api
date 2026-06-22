class Board < ApplicationRecord
  belongs_to :project
  has_many :lists, dependent: :destroy

  validates :name, presence: true, length: { minimum: 1, maximum: 255 }
end
