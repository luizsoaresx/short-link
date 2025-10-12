Rails.application.routes.draw do

  devise_for :users

  resources :links

  root 'links#index'

  get '/:short_code', to: 'redirect#show', as: :short
end
