class AuthorsController < ApplicationController
  def index
    # @authors = Author.all # < the N+1 trap
    @authors = Author.includes(books: :reviews).all
  end
end
