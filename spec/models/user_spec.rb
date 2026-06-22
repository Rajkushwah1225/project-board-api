require 'rails_helper'

RSpec.describe User, type: :model do
  it { should have_many(:projects) }

  it do
    should have_many(:assigned_cards)
      .class_name('Card')
      .with_foreign_key('assigned_user_id')
  end
end
