class BooksController < ApplicationController
  def purchase
    @book = Book.find(params[:id])

    result = BookPurchaseService.new(
      user: current_user,
      book: @book,
      quantity: params[:quantity]
    ).call

    if result.success?
      redirect_to root_path, notice: "Purchase complete!"
    else
      redirect_to @book, alert: result.error
    end
  end
end
