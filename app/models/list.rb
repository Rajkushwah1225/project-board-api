class List < ApplicationRecord
  belongs_to :board
  has_many :cards, dependent: :destroy

  validates :title, presence: true, length: { minimum: 1, maximum: 255 }
end
