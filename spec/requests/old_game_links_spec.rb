require "rails_helper"

RSpec.describe "old game links", type: :request do
  %w[/tours /tours/12 /tours?status=complete /stats].each do |path|
    it "permanently redirects #{path} to the knight subdomain" do
      get path

      expect(response).to redirect_to("https://knight.sidquinsaat.com#{path}")
      expect(response).to have_http_status(:moved_permanently)
    end
  end
end
