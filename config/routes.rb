Rails.application.routes.draw do

  root 'gossips#index'

  get '/team', to: 'static_pages#team'

  get '/contact', to: 'static_pages#contact'

  get '/welcome/:first_name',
      to: 'static_pages#welcome',
      as: 'welcome'

  resources :gossips, only: [:index, :show, :new, :create]

  resources :users, only: [:show]

end