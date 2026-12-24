require "rails_helper"

RSpec.describe "coming soon page", type: :request do
  it "says the site is coming soon and links to the projects" do
    get "/"

    expect(response).to be_successful
    expect(response.body).to include("Coming soon")
    expect(response.body).to include("https://knight.sidquinsaat.com")
    expect(response.body).not_to include("pillard")
  end
end
