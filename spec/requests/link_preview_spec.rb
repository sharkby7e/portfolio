require "rails_helper"

RSpec.describe "link preview", type: :request do
  it "describes the site to apps that unfurl links" do
    get "/"

    expect(response.body).to include(
      '<meta property="og:title" content="Sid Quinsaat">',
      '<meta property="og:description" content="I build web apps and write about them.">',
      '<meta property="og:image" content="http://www.example.com/icon.png">',
      '<meta name="twitter:card" content="summary">'
    )
  end
end
