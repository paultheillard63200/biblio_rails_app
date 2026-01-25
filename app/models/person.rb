class Person < ApplicationRecord
  has_many :books, dependent: :nullify

  validates :nom, presence: true
  validates :prenom, presence: true

  scope :search, ->(query) {
    if query.present?
      term = "%#{query.downcase}%"
      where("LOWER(nom) LIKE ? OR LOWER(prenom) LIKE ?", term, term)
    else
      all
    end
  }
end
