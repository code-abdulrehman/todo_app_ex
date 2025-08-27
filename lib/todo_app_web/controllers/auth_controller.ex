defmodule TodoAppWeb.AuthController do
  use TodoAppWeb, :controller

  alias TodoApp.Accounts

  def login(conn, _params) do
    render(conn, :login)
  end

  def login_post(conn, %{"user" => %{"email" => email, "password" => password}}) do
    case Accounts.authenticate_user(email, password) do
      {:ok, user} ->
        conn
        |> put_session(:current_user, user)
        |> put_flash(:info, "Welcome back!")
        |> redirect(to: ~p"/todos")

      {:error, :invalid_credentials} ->
        conn
        |> put_flash(:error, "Invalid email or password.")
        |> render(:login)
    end
  end

  def register(conn, _params) do
    render(conn, :register)
  end

  def register_post(conn, %{"user" => user_params}) do
    case Accounts.create_user(user_params) do
      {:ok, user} ->
        conn
        |> put_session(:current_user, user)
        |> put_flash(:info, "Account created successfully!")
        |> redirect(to: ~p"/todos")

      {:error, changeset} ->
        conn
        |> put_flash(:error, "Registration failed. Please check your input.")
        |> render(:register, changeset: changeset)
    end
  end

  def logout(conn, _params) do
    conn
    |> delete_session(:current_user)
    |> put_flash(:info, "Logged out successfully.")
    |> redirect(to: ~p"/auth/login")
  end
end
