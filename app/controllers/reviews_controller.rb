class ReviewsController < ApplicationController
  def create
    @review = Review.new(review_params.merge(user: current_user))

    if @review.save
      result = ReviewModerationService.new(@review).call
      notice = result.success? ? "Review submitted!" : result.error
      redirect_to @review.book, notice: notice
    else
      render :new, status: :unprocessable_entity
    end
  end
end
