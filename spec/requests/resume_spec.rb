require "rails_helper"

RSpec.describe "resume", type: :request do
  it "shows the PDF in the browser" do
    get "/resume"

    expect(response).to be_successful
    expect(response.media_type).to eq("application/pdf")
    expect(response.headers["content-disposition"]).to start_with("inline")
  end
end
