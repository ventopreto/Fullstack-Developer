# frozen_string_literal: true

class AddFullNameAndRoleToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :full_name, :string
    add_column :users, :role, :integer, default: 0
  end
end
