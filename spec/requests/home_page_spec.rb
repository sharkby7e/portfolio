require "rails_helper"

RSpec.describe "home page", type: :request do
  before { get "/" }

  it "introduces Sid in place of the coming soon page" do
    expect(response.body).to include("I build web apps and write about them.")
    expect(response.body).not_to include("Coming soon")
  end

  it "shows the cat" do
    expect(response.body).to include("(&gt;^.^&lt;)")
  end

  it "has a header linking home" do
    expect(response.body).to match(%r{<header.*href="/".*Sid Quinsaat.*</header>}m)
  end

  it "lists Knight's Tour and Pillard under projects" do
    expect(response.body).to include("Projects", "https://knight.sidquinsaat.com", "https://pillard.sidquinsaat.com")
  end

  it "links to contacts in the footer" do
    footer = response.body[%r{<footer.*</footer>}m]

    expect(footer).to include("mailto:sgquin@gmail.com", "https://github.com/sharkby7e")
    expect(footer).to include("https://www.linkedin.com/in/sid-quinsaat", %q(href="/resume"))
    expect(footer).to include("(&gt;^.^&lt;)")
  end
end
