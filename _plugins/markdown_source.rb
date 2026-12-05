# Liquid filter: returns the raw Markdown body of a document, i.e. everything
# after the YAML front matter. Used to embed the Markdown source of a post
# in RSS feeds via the source:markdown element.
#
# Usage in templates: {{ post | markdown_source | xml_escape }}
module Jekyll
  module MarkdownSourceFilter
    FRONT_MATTER = /\A---[[:space:]]*\n.*?\n(---+|\.\.\.)[[:space:]]*\n?/m.freeze

    def markdown_source(input)
      path = if input.is_a?(String)
               input
             elsif input.respond_to?(:[])
               input['path']
             end
      return '' unless path.is_a?(String) && File.extname(path) == '.md' && File.file?(path)

      File.read(path).sub(FRONT_MATTER, '')
    end
  end
end

Liquid::Template.register_filter(Jekyll::MarkdownSourceFilter)
