class HomeController < ApplicationController
  def index
    # Get hero slides for the slider
    @hero_slides = HeroSlide.active.ordered
    
    # Get categories for navigation
    @categories = Category.includes(:subcategories).all
    
    # Get posts for gallery
    posts = Post.all
    @gallery_groups = posts.each_slice(6).to_a
  end
  
  def about
  end
  
  def contact
  end
end
