require 'rails_helper'

RSpec.describe Card, type: :model do
  it { should belong_to(:list) }

  it do
    should belong_to(:assigned_user)
      .class_name('User')
      .optional
  end
end
