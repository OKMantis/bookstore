class BooksController < ApplicationController
  def purchase
    @book = Book.find(params[:id])

    # Validation logic in controller
    if @book.stock_count < params[:quantity].to_i
      redirect_to @book, alert: "Not enough stock"
      return
    end

    # Business logic in controller
    total = @book.price * params[:quantity].to_i
    if current_user.loyalty_member?
      total *= 0.9
    end

    # DB writes scattered everywhere
    @book.update!(stock_count: @book.stock_count - params[:quantity].to_i)
    Order.create!(user: current_user,  book: @book, quantity: params[quantity], total: total)

    # Side effects crammed in
    UserMailer.purchase_confirmation(current_user, @book).deliver_later

    redirect_to root_path, notice: "Purchase complete!"
  end
end
