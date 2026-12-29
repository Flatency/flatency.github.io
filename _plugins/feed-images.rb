# Chirpy resolves media_subpath in the layout. Feed readers see the unwrapped post.
Jekyll::Hooks.register :posts, :post_render do |post|
  subpath = post.data["media_subpath"]
  next unless subpath && post.content.include?("<img")

  prefix = [post.site.config["url"], post.site.config["baseurl"], subpath]
           .map { |part| part.to_s.delete_suffix("/") }.join
  post.content = post.content.gsub(%r{(<img\b[^>]*?\bsrc=["'])(?!/|[\w+.-]+:)}) do
    "#{Regexp.last_match(1)}#{prefix}/"
  end
end
