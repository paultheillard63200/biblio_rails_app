class Book < ApplicationRecord
  belongs_to :person, optional: true

  validates :titre, presence: true
  validates :auteur, presence: true

  scope :search, ->(query) {
    if query.present?
      term = "%#{query.downcase}%"
      where("LOWER(titre) LIKE ? OR LOWER(auteur) LIKE ?", term, term)
    else
      all
    end
  }
end
