class DropAttachmentsTable < ActiveRecord::Migration[8.0]
  def change
    drop_table :attachments, if_exists: true
  end
end
