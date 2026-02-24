class ReviewAuthMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    request = Rack::Request.new(env)

    if review_post_request?(request) && unauthenticated?(env)
      return [
        401,
        { "Content-Type" => "application/json" },
        [{ error: "Unauthorized" }.to_json]
      ]
    end

    @app.call(env)
  end

  private

  def review_post_request?(request)
    request.post? && request.path.match?(%r{^/books/\d+/reviews$})
  end

  def unauthenticated?(env)
    env["warden"].nil? || !env["warden"].authenticated?
  end
end
