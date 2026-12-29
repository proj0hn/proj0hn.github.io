# 글에 date가 없으면 GitHub에 처음 올린 시각을 사용한다.
Jekyll::Hooks.register :posts, :post_init do |post|
  first_commit = `git log --format=%ct -- "#{ post.path }"`.split.last
  post.data['date'] = Time.at(first_commit.to_i) if first_commit
end
