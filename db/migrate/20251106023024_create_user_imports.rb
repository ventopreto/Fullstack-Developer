class CreateUserImports < ActiveRecord::Migration[7.1]
  def change
    create_table :user_imports do |t|

      t.timestamps
    end
  end
end
