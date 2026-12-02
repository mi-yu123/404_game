class ForumPostsController < ApplicationController
  def show
    @post = ForumPost.find(params[:id])
  end
end
