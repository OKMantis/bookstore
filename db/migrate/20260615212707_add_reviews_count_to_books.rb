class AddReviewsCountToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :reviews_count, :integer, default: 0
  end
end
