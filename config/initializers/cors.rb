Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins '*' # You can replace '*' with 'http://localhost:3000' for security

    resource '*',
             headers: :any,
             methods: %i[get post patch put delete options head]
  end
end
