A simple Rails URL shortener with a basic UI, API (token auth) and Swagger docs.
Setup Instructions

1.Clone the repo

git clone https://github.com/binit220/url_shortener.git
cd url_shortener

Install dependencies

bundle install

rails db:create db:migrate db:seed


Run server



Visit: http:localhost:3000

Web Interface

Go to root path (/) → Enter a long URL → Get a short URL.

Example:
Long - https://example.com/abc
Short - http://localhost:3000/Ab12Cd

API Usage
Authentication

All API requests require an API Key via Authorization header.

Example:

Authorization: Bearer <YOUR_TOKEN>


Default key (from db/seeds.rb):

rails db:seed
# copy token from logs

Create Short URL
POST /api/v1/short_urls
Content-Type: application/json
Authorization: Bearer <YOUR_TOKEN>

{
  "long_url": "https://example.com"
}


Response:

{
  "short_url": "http://localhost:3000/Ab12Cd",
  "long_url": "https://example.com"
}



this is the curl you can use this curl for testing and replace the tocken

curl -X POST "http://localhost:3000/api/v1/short_urls" \
-H "Authorization: Bearer <YOUR_TOKEN>" \
-H "Content-Type: application/json" \
-d '{"long_url":"https://example.com"}'



API Docs (Swagger)
