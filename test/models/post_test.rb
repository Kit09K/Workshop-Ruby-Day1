require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "cannot edit published post" do
    user = User.create!(email: "test@example.com", password: "password123")
    post = Post.create!(title: "Hello", body: "content", published: true, user: user)
    post.title = "Edited Title"
    assert_not post.valid?, "Published post should be invalid when edited"
  end

  test "draft post can be published" do
    user = User.create!(email: "draft@example.com", password: "password123")
    post = Post.create!(title: "Draft", body: "content", published: false, user: user)
    post.update!(published: true)
    assert post.published?
  end
end