# frozen_string_literal: true

require "test_helper"

class TalkListComponentTest < ViewComponent::TestCase
  test "renders talks list" do
    talks = Talk.all

    render_inline(TalkListComponent.new(talks:))

    assert_selector("h2", text: "Conferences")
    assert_selector("h2", text: "Meetups")
    assert_selector("h2", text: "Podcasts")

    assert_selector("ul") do
      talks.each do |talk|
        assert_selector("a", text: /#{Regexp.escape(talk.title)}/) do |element|
          assert_equal(talk.url, element[:href])
          assert_selector("h3", text: talk.title)
          assert_selector("p", text: talk.event)
          assert_selector("p", text: talk.description)
        end
      end
    end
  end
end
