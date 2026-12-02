class ForumController < ApplicationController
  def index
    @posts = ForumPost.order(posted_at: :desc)
  end
end
