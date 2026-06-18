require 'rails_helper'

RSpec.describe BookPurchaseService do
  let(:user) { create(:user) }
  let(:book) { create(:book, price: 10.00, stock_count: 5) }

  subject(:service) { described_class.new(user: user, book: book, quantity: 2) }

  context "when stock is sufficient" do
    it "returns a successful result" do
      result = service.call
      expect(result.success).to be true
      expect(result.order).to be_an(Order)
    end

    it "decrements stock" do
      expect { service.call }.to change { book.reload.stock_count }.by(-2)
    end

    it "applies loyalty discount" do
      user.update!(loyalty_member: true)
      result = service.call
      expect(result.order.total).to eq(18.0)
    end
  end

  context "when stock is insufficient" do
    before { book.update!(stock_count: 1) }

    it "returns a failure result" do
      result = service.call
      expect(result.success?).to be false
      expect(result.error).to eq("Not enough stock")
    end

    it "does not create an order" do
      expect { service.call }.not_to change(Order, :count)
    end
  end
end
