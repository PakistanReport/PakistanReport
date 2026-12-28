# Approved historical author credits are scoped to exact published URLs.
# New posts require an explicit author field; no category-wide future reassignment.
module Jekyll
  class PrHistoricalAuthorCredit < Generator
    safe true
    priority :highest

    def generate(site)
      profile = site.data.fetch("pr_kamran")
      paths = profile.fetch("approved_historical_paths").to_h { |url| [url, true] }
      matched = 0
      site.posts.docs.each do |post|
        next unless paths[post.url]
        post.data["author"] = profile.fetch("name")
        matched += 1
      end
      Jekyll.logger.info "Author credits:", "#{matched} of #{paths.size} approved historical articles credited to #{profile.fetch('name')}"
      if matched != paths.size
        Jekyll.logger.warn "Author credits:", "Some approved URLs are absent from this build; inspect the archive."
      end
    end
  end
end
