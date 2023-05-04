require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "should get items page" do 
    get items_url
    assert_response :success
  end
end
