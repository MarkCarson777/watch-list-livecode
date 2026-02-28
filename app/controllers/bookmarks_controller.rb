# Handles creating bookmarks (nested under a list) and destroying bookmarks.
class BookmarksController < ApplicationController
  # Load the parent list before new/create so we can build a bookmark for it.
  before_action :set_list, only: [ :new, :create ]
  # GET /lists/:list_id/bookmarks/new — build a new bookmark for the form.
  def new
    @bookmark = @list.bookmarks.build
  end

  # POST /lists/:list_id/bookmarks — create bookmark; redirect to list or re-render new on errors.
  def create
    @bookmark = @list.bookmarks.build(bookmark_params)
    if @bookmark.save
      redirect_to @list
    else
      render :new, status: :unprocessable_entity
    end
  end

  # DELETE /bookmarks/:id — delete the bookmark and redirect back to its list.
  def destroy
    @bookmark = Bookmark.find(params[:id])
    @bookmark.destroy
    redirect_to @bookmark.list
  end

  private

  # Set @list from list_id in the URL (used by new and create).
  def set_list
    @list = List.find(params[:list_id])
  end

  # Strong params: only allow :movie_id and :comment for bookmark creation.
  def bookmark_params
    params.require(:bookmark).permit(:movie_id, :comment)
  end
end
