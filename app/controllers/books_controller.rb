class BooksController < ApplicationController
  before_action :ensure_correct_user, only: [:edit, :update, :destroy]
  def index
    @book = Book.new
    @books = Book.all
  end

  def create
    @book = Book.new(book_params)
    @book.user = Current.user
    if @book.save
      redirect_to book_path(@book), notice: "Book was successfully created."
    else
      @books = Book.all
      render :index, status: :unprocessable_entity
    end
 end

 def show
 @book = Book.find(params[:id])
 @book_comment = BookComment.new
 @new_book = Book.new
 end

 def destroy
  @book = Book.find(params[:id])
  @book.destroy
  redirect_to books_path
end

def edit
  @book = Book.find(params[:id])
end

def update
  @book = Book.find(params[:id])
  if @book.update(book_params)
    redirect_to book_path(@book), notice: "You have updated book successfully."
  else
    render :edit, status: :unprocessable_entity
  end
end

private

def ensure_correct_user
  @book = Book.find(params[:id])
  unless @book.user == Current.user
    redirect_to books_path
  end
end

  def book_params
    params.require(:book).permit(:title, :body)
  end
end
