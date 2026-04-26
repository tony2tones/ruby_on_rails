require "test_helper"

class EventsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @event = events(:one)
  end

  test "should get index" do
    get api_events_url, as: :json
    assert_response :success
  end

  test "should create event" do
    assert_difference("Event.count") do
      post api_events_url, params: { event: { event_type: @event.event_type, minute: @event.minute, match_id: @event.match_id, player_id: @event.player_id } }, as: :json
    end

    assert_response :created
  end

  test "should show event" do
    get api_event_url(@event), as: :json
    assert_response :success
  end

  test "should update event" do
    patch api_event_url(@event), params: { event: { event_type: @event.event_type, minute: @event.minute } }, as: :json
    assert_response :success
  end

  test "should destroy event" do
    assert_difference("Event.count", -1) do
      delete api_event_url(@event), as: :json
    end

    assert_response :no_content
  end
end
