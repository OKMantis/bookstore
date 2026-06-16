class AddStockCountToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :stock_count, :integer
  end
end
