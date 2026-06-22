class Project < ApplicationRecord
  belongs_to :user
  has_many :boards, dependent: :destroy

  validates :title, presence: true, length: { minimum: 1, maximum: 255 }
  validates :description, length: { maximum: 2000 }, allow_blank: true
end
