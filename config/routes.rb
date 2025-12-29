Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  namespace :api do
    namespace :v1 do
      resources :schools
      resources :school_admins do
        collection do
          put :update_assigned_school
          get :dashboard
        end
      end
      get 'dashboard', to: 'dashboard#stats'
      post 'login', to: 'auth#login'
      post 'signup', to: 'auth#signup'
      get 'get_user', to: 'users#get_user'
      resources :courses do
        member do
          get :get_courses
        end
      end
      resources :batches do
        member do
          get :get_batches
          get :enrollments
          get :classmates
        end
      end
      resources :enrollments, only: [:index, :create] do
        member do
          patch :approve
          patch :reject
        end
      end
    end
  end

  get '/login', to: 'web/sessions#new'
  get '/signup', to: 'web/sessions#signup'
  get '/dashboard', to: 'web/sessions#dashboard'
  get '/admin', to: 'web/admin#index'

  get '/school/index', to: 'web/schools#index'
  get '/school/new', to: 'web/schools#new'
  get '/school/show/:id', to: 'web/schools#show'

  get '/school_admins/index', to: 'web/school_admins#index'
  get '/school_admins/new', to: 'web/school_admins#new'
  get '/school_admins/show/:id', to: 'web/school_admins#show'
  get '/school_admins/dashboard', to: 'web/school_admins#dashboard'
  get '/school_admins/update_assigned_school', to: 'web/school_admins#update_assigned_school'

  get '/course/index', to: 'web/courses#index'
  get '/course/new', to: 'web/courses#new'
  get '/course/show/:id', to: 'web/courses#show'

  get '/batche/index', to: 'web/batches#index'
  get '/batche/new', to: 'web/batches#new'
  get '/batche/show/:id', to: 'web/batches#show'
  get 'batches/:batch_id/classmates', to: 'web/batches#classmates'

  get '/enrollment/index', to: 'web/enrollments#index'
  get '/enrollment/new', to: 'web/enrollments#new'
  get '/enrollment/show/:id', to: 'web/enrollments#show'

  get '/student/dashboard', to: 'web/students#dashboard'
  get '/student/new', to: 'web/students#new'
  get '/student/show/:id', to: 'web/students#show'
end
