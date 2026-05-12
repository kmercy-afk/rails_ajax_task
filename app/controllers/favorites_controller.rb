class FavoritesController < ApplicationController

  def create
    @blog = Blog.find(params[:blog_id])
    current_user.favorites.create(blog_id: @blog.id)

    respond_to do |format|
      format.js
    end
  end

  def destroy
    favorite = current_user.favorites.find(params[:id])
    @blog = favorite.blog
    favorite.destroy

    respond_to do |format|
      format.js
    end
  end

end