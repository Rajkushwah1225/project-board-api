class CardSerializer < ActiveModel::Serializer
  attributes :id,
             :title,
             :description,
             :due_date,
             :position,
             :list_id,
             :assigned_user_id
end
