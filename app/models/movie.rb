# A movie that can be bookmarked in one or more lists.
class Movie < ApplicationRecord
  # A movie can appear in many bookmarks (and thus in many lists).
  has_many :bookmarks

  # Title must be present and unique; overview must be present.
  validates :title, uniqueness: true, presence: true
  validates :overview, presence: true
end
