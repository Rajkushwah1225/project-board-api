class BoardSerializer < ActiveModel::Serializer
  attributes :id,
             :name,
             :project_id

  has_many :lists
end
