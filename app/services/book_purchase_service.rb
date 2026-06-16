class BookPurchaseService
  Result = Struct.new(:success?, :error, :order)

  def initialize(user:, book:, quantity:)
    @user = user
    @book = book
    @quantity = quantity.to_i
  end

  def call
    return failure("Not enough stock") unless sufficient_stock?

    order = nil
    ActiveRecord::Base.transaction do
      @book.decrement!(:stock_count, @quantity)
      order = Order.create!(
        user: @user,
        book: @book,
        quantity: @quantity,
        total: calculate_total
      )
    end

    # UserMailer.purchase_confirmation(@user, @book).deliver_later
    success(order)
  end

  private

  def sufficient_stock?
    @book.stock_count >= @quantity
  end

  def calculate_total
    base = @book.price * @quantity
    @user.loyalty_member? ? base * 0.9 : base
  end

  def success(order) = Result.new(true, nil, order)
  def failure(msg) = Result.new(false, msg, nil)
end