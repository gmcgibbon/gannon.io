# frozen_string_literal: true

module Blog
  class DocumentRenderer
    class << self
      def render(text, extensions:, context:, **)
        extensions.reduce(text) do |result, extension|
          send(:"render_#{extension}", result, context:)
        end
      end

      private

      def render_erb(text, context:)
        render_with_action_view(text, context:, type: :erb)
      end

      def render_md(text, context:)
        render_with_action_view(text, context:, type: :md)
      end

      def render_with_action_view(text, context:, type:)
        options = { inline: text, type: }

        context.render(**options)
      end
    end
  end
end

