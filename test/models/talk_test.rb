# frozen_string_literal: true

require "test_helper"

class TalkTest < ActiveSupport::TestCase
  test "attributes" do
    assert_attributes(
      Talk.first,
      id: String,
      venue: String,
      type: String,
      title: String,
      description: String,
      url: String,
      given_at: Date,
      recorded: TrueClass,
    )
  end

  test "finds talks by id" do
    assert_equal(Talk.first, Talk.find("some_conf_2021"))
  end

  test "#event" do
    assert_equal("Some Conference 2021", Talk.first.event)
    assert_equal("Some Meetup February 2021", Talk.all[1].event)
    assert_equal("Some Podcast March 2021", Talk.all[2].event)
  end
end
