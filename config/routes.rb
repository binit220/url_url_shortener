Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  root "urls#new"
  resources :urls, only: [:new, :create, :show]

  get '/:short_code', to: 'urls#redirect', as: :short


  namespace :api do
    namespace :v1 do
      resources :short_urls, only: [:create]
    end
  end
end