class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.string :title
      t.datetime :match_date

      t.timestamps
    end
  end
end
