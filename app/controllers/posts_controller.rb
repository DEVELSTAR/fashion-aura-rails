class PostsController < ApplicationController
  before_action :set_post, only: [:show]

  def show
    # Get related products from the same subcategory
    @related_posts = Post.where(subcategory: @post.subcategory)
                           .where.not(id: @post.id)
                           .limit(6)
    
    # Get all categories for navigation
    @categories = Category.includes(:subcategories).all
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end
end
