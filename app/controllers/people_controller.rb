class PeopleController < ApplicationController
  before_action :set_person, only: [:show, :edit, :update, :destroy, :return_all_books, :borrow_book]

  def index
    @people = Person.search(params[:query]).order(:nom, :prenom)
  end

  def show
    @available_books = Book.where(person_id: nil).order(:titre)
  end

  def new
    @person = Person.new
  end

  def create
    @person = Person.new(person_params)

    if @person.save
      redirect_to @person, notice: "La personne a été créée avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @person.update(person_params)
      redirect_to @person, notice: "La personne a été mise à jour avec succès."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @person.destroy
    redirect_to people_path, notice: "La personne a été supprimée avec succès."
  end

  def return_all_books
    @person.books.update_all(person_id: nil)
    redirect_to @person, notice: "Tous les livres ont été rendus."
  end

  def borrow_book
    book = Book.find(params[:book_id])
    book.update(person_id: @person.id)
    redirect_to @person, notice: "Le livre \"#{book.titre}\" a été emprunté."
  end

  private

  def set_person
    @person = Person.find(params[:id])
  end

  def person_params
    params.require(:person).permit(:nom, :prenom, :email)
  end
end
