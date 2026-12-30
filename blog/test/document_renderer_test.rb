# frozen_string_literal: true

require "test_helper"

module Blog
  class DocumentRendererTest < ActiveSupport::TestCase
    test ".render renders erb" do
      document = DocumentRenderer.render(
        erb_document,
        extensions: %w(erb),
        context: list_context(title: "Grocery", items: %w(apples oranges bananas)),
      )

      assert_equal(<<~HTML, document)
        <h1>Heading</h1>

        <p>Grocery list</p>
        <ul>
          <li><p>apples</p></li>
          <li><p>oranges</p></li>
          <li><p>bananas</p></li>
        </ul>
      HTML
    end

    test ".render uses Action View helpers" do
      document = DocumentRenderer.render(
        "<%= content_tag(:strong, title) %>",
        extensions: %w(erb),
        context: list_context(title: "Grocery", items: []),
      )

      assert_equal("<strong>Grocery</strong>", document)
    end

    test ".render renders md" do
      document = DocumentRenderer.render(
        md_document,
        extensions: %w(md),
        context: list_context(title: "Grocery", items: []),
      )

      assert_equal(<<~HTML, document)
        <h1>Heading</h1>

        <p>Grocery list</p>

        <ul>
        <li>apples</li>
        <li>oranges</li>
        <li>bananas</li>
        </ul>
      HTML
      assert_predicate(document, :html_safe?)
    end

    test ".render renders mixed" do
      document = DocumentRenderer.render(
        mixed_document,
        extensions: %w(erb md),
        context: list_context(title: "Grocery", items: %w(apples oranges bananas)),
      )

      assert_equal(<<~HTML, document)
        <h1>Heading</h1>

        <p>Grocery list</p>

        <ul>
        <li>apples</li>
        <li>oranges</li>
        <li>bananas</li>
        </ul>
      HTML
    end

    private

    def list_context(title:, items:)
      ActionView::Base.with_empty_template_cache.empty.tap do |context|
        context.define_singleton_method(:title) { title }
        context.define_singleton_method(:items) { items }
      end
    end

    def erb_document
      <<~ERB
        <h1>Heading</h1>

        <p><%= title %> list</p>
        <ul>
        <% items.each do |item| %>
          <li><p><%= item %></p></li>
        <% end %>
        </ul>
      ERB
    end

    def md_document
      <<~MD
        # Heading

        Grocery list

        - apples
        - oranges
        - bananas
      MD
    end

    def mixed_document
      <<~ERB
        # Heading

        <%= title %> list

        <% items.each do |item| %>
        - <%= item %>
        <% end %>
      ERB
    end
  end
end
