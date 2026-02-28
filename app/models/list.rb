# A list (e.g. "Action Movies") that groups bookmarks.
class List < ApplicationRecord
  # A list has many bookmarks; destroying the list deletes its bookmarks.
  has_many :bookmarks, dependent: :destroy
  # Movies are reached via bookmarks (many-to-many: list -> bookmarks -> movies).
  has_many :movies, through: :bookmarks

  # List name must be present and unique across all lists.
  validates :name, uniqueness: true, presence: true
end
