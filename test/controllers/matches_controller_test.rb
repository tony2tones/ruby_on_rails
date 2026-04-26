require "test_helper"

class MatchesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @match = matches(:one)
  end

  test "should get index" do
    get api_matches_url, as: :json
    assert_response :success
  end

  test "should create match" do
    assert_difference("Match.count") do
      post api_matches_url, params: { match: { match_date: @match.match_date, title: @match.title } }, as: :json
    end

    assert_response :created
  end

  test "should show match" do
    get api_match_url(@match), as: :json
    assert_response :success
  end

  test "should update match" do
    patch api_match_url(@match), params: { match: { match_date: @match.match_date, title: @match.title } }, as: :json
    assert_response :success
  end

  test "should destroy match" do
    assert_difference("Match.count", -1) do
      delete api_match_url(@match), as: :json
    end

    assert_response :no_content
  end
end
