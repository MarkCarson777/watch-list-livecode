# Handles CRUD for lists (index, show, new, create).
class ListsController < ApplicationController
  # GET /lists — load all lists for the index page.
  def index
    @lists = List.all
  end

  # GET /lists/:id — load one list (with its bookmarks/movies) for the show page.
  def show
    @list = List.find(params[:id])
  end

  # GET /lists/new — build a new unsaved list for the new form.
  def new
    @list = List.new
  end

  # POST /lists — create a list from form params; redirect or re-render new on validation errors.
  def create
    @list = List.new(list_params)
    if @list.save
      redirect_to @list
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Strong params: only allow :name for list creation/update.
  def list_params
    params.require(:list).permit(:name)
  end
end
