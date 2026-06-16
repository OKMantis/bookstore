class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :book, null: false, foreign_key: true
      t.integer :quantity
      t.string :total
      t.string :decimal

      t.timestamps
    end
  end
end
