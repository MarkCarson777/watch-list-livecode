# Join model: links a movie to a list with an optional comment.
class Bookmark < ApplicationRecord
  # Each bookmark references one movie and one list.
  belongs_to :movie
  belongs_to :list

  # Comment must be at least 6 characters if provided.
  validates :comment, length: { minimum: 6 }
  # Same movie cannot be bookmarked twice in the same list.
  validates :movie_id, uniqueness: { scope: :list_id,
    message: "already bookmarked in this list" }
end
