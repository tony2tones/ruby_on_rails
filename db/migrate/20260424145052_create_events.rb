class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :event_type
      t.integer :minute

      t.timestamps
    end
  end
end
