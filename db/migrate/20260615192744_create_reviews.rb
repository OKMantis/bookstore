class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.string :body
      t.integer :rating
      t.references :book, null: false, foreign_key: true

      t.timestamps
    end
  end
end
