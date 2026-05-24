require 'sinatra'
require 'pg'
require 'json'

set :bind, '0.0.0.0'
set :port, 80

get '/' do
  # Test Database Connection
  db_status = "Connected Successfully!"
  begin
    conn = PG.connect(
      host: ENV['DB_HOST'],
      dbname: ENV['DB_NAME'],
      user: ENV['DB_USER'],
      password: ENV['DB_PASSWORD']
    )
    conn.close
  rescue => e
    db_status = "Failed to connect: #{e.message}"
  end

  # Frontend HTML presentation Layer
  <<-HTML
  <!DOCTYPE html>
  <html>
  <head>
    <title>Three-Tier Ruby App</title>
    <style>
      body { font-family: Arial, sans-serif; text-align: center; margin-top: 50px; background-color: #f4f4f9; }
      .container { border: 1px solid #ccc; padding: 20px; display: inline-block; background: white; border-radius: 8px; }
      .status { color: green; font-weight: bold; }
    </style>
  </head>
  <body>
    <div class="container">
      <h1>Echo Message: Hello from the AWS Three-Tier Architecture!</h1>
      <p>Database Status: <span class="status">#{db_status}</span></p>
    </div>
  </body>
  </html>
  HTML
end

