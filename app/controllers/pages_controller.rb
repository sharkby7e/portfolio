class PagesController < ApplicationController
  def home
  end

  def resume
    send_file Rails.root.join("app/documents/resume.pdf"),
      filename: "Sid Quinsaat - Resume.pdf", type: "application/pdf", disposition: "inline"
  end
end
