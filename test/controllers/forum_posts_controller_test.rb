require "test_helper"

class ForumPostsControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get forum_posts_show_url
    assert_response :success
  end
end
