class PagesController < ApplicationController
  before_action :authenticate_user!, except: [:home]
  def home
    @posts = Post.all
  end
end
