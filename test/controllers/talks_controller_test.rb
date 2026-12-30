# frozen_string_literal: true

require "test_helper"

class TalksControllerTest < ActionDispatch::IntegrationTest
  test "index lists talks" do
    get("/talks")

    assert_select("title", text: "Gannon's Talks")
    assert_select("meta[name=description]") do |(element)|
      assert_equal("Conference talks and podcasts with Gannon McGibbon.", element[:content])
    end
    assert_select("h1", text: "Gannon's Talks")
    assert_select("h2", text: "Conferences")
    assert_select("h2", text: "Meetups")
    assert_select("h2", text: "Podcasts")
    Talk.latest.each do |talk|
      assert_select("a[href='#{talk.url}']") do
        assert_select("h3", text: talk.title)
        assert_select("p", text: talk.event)
        assert_select("p", text: talk.description)
      end
    end
  end
end
