Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # The game used to live on this domain.
  get "/:section(/*rest)",
    constraints: { section: /tours|stats/ },
    to: redirect { |_params, request| "https://knight.sidquinsaat.com#{request.fullpath}" }

  root "pages#coming_soon"
end
