defmodule TodoAppWeb.Router do
  use TodoAppWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {TodoAppWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :put_current_user
  end

  pipeline :ensure_auth do
    plug :ensure_authenticated
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  defp put_current_user(conn, _opts) do
    current_user = get_session(conn, :current_user)
    assign(conn, :current_user, current_user)
  end

  defp ensure_authenticated(conn, _opts) do
    if get_session(conn, :current_user) do
      conn
    else
      conn
      |> put_flash(:error, "You must be logged in to access this page.")
      |> redirect(to: "/auth/login")
      |> halt()
    end
  end

    # Public routes (no authentication required)
  scope "/", TodoAppWeb do
    pipe_through :browser

    get "/", PageController, :home

    # Authentication routes
    get "/auth/login", AuthController, :login
    post "/auth/login", AuthController, :login_post
    get "/auth/register", AuthController, :register
    post "/auth/register", AuthController, :register_post
    get "/auth/logout", AuthController, :logout
  end

  # Protected routes (authentication required)
  scope "/", TodoAppWeb do
    pipe_through [:browser, :ensure_auth]

    live "/password-gen", PasswordGen

    live "/todos", TodoLive.Index, :index
    live "/todos/new", TodoLive.Form, :new
    live "/todos/:id/edit", TodoLive.Form, :edit
    live "/todos/:id", TodoLive.Show, :show
    live "/todos/:id/show/edit", TodoLive.Show, :edit

    live "/tasks", TaskLive.Index, :index
    live "/tasks/new", TaskLive.Form, :new
    live "/tasks/:id/edit", TaskLive.Form, :edit
    live "/tasks/:id", TaskLive.Show, :show

    live "/books", BookLive.Index, :index

    live "/users", UserLive.Index, :index
    live "/users/new", UserLive.Form, :new
    live "/users/:id/edit", UserLive.Form, :edit
    live "/users/:id", UserLive.Show, :show
  end


  # Other scopes may use custom stacks.
  # scope "/api", TodoAppWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:todo_app, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: TodoAppWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
