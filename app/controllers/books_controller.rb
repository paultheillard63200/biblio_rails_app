class BooksController < ApplicationController
  before_action :set_book, only: [:show, :edit, :update, :destroy, :return_book]
  before_action :set_people, only: [:new, :edit]

  def index
    @books = Book.search(params[:query]).order(:titre)
  end

  def show
  end

  def new
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)

    if @book.save
      redirect_to @book, notice: "Le livre a été créé avec succès."
    else
      set_people
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Le livre a été mis à jour avec succès."
    else
      set_people
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @book.destroy
    redirect_to books_path, notice: "Le livre a été supprimé avec succès."
  end

  def return_book
    @book.update(person_id: nil)
    redirect_to request.referer || @book, notice: "Le livre \"#{@book.titre}\" a été rendu."
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def set_people
    @people = Person.order(:nom, :prenom)
  end

  def book_params
    params.require(:book).permit(:titre, :auteur, :person_id)
  end
end
