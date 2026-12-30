# frozen_string_literal: true

module Blog
  class Engine < ::Rails::Engine
    isolate_namespace(Blog)

    config.blog = ActiveSupport::OrderedOptions.new

    initializer "blog.action_view" do
      ActiveSupport.on_load(:action_view) do
        ActionView::Template.register_template_handler(:md, Blog::MarkdownRenderer)
      end
    end
  end
end
