class AddMatchAndPlayerToEvents < ActiveRecord::Migration[8.1]
  def change
    add_reference :events, :match, null: false, foreign_key: true
    add_reference :events, :player, null: false, foreign_key: true
  end
end
