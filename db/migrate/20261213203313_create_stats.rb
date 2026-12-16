class CreateStats < ActiveRecord::Migration[8.1]
  def change
    create_table :stats do |t|
      t.string :label
      t.integer :value

      t.timestamps
    end
  end
end
