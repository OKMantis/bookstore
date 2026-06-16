class ReviewModerationService
  Result = Struct.new(:success?, :error)

  BANNED_WORDS = %w[spam scam fake].freeze

  def initialize(review)
    @review = review
  end

  def call
    return failure("Content contains banned words") if contains_banned_words?
    return failure("Too short to be helpful") if too_short?

    @review.update!(status: :approved)
    # AuthorMailer.new_review_notification(@review).deliver_later
    success
  end

  private

  def contains_banned_words?
    BANNED_WORDS.any? { |w| @review.body.downcase.include?(w) }
  end

  def too_short?
    @review.body.split.length < 5
  end

  def success = Result.new(true, nil)
  def failure(msg) = Result.new(false, msg)
end