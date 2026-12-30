# frozen_string_literal: true

require "redcarpet"

module Blog
  class MarkdownRenderer
    PARSER = Redcarpet::Markdown.new(
      Redcarpet::Render::HTML, fenced_code_blocks: true, tables: true,
    )

    def self.call(_template, source)
      "output_buffer.safe_concat(#{PARSER.render(source).inspect});"
    end
  end
end
