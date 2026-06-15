5.times do |i|
  author = Author.create!(
    name: "Author #{i + 1}",
    bio: "Bio for author #{i + 1}"
  )
  4.times do |j|
    book = author.books.create!(
      title: "Book #{j + 1} by #{author.name}",
      year: 2000 + j
    )
    3.times do |k|
      book.reviews.create!(
        body: "Review #{k + 1}",
        rating: rand(1..5)
      )
    end
  end
end
