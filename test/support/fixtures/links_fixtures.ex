defmodule TodoApp.LinksFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `TodoApp.Links` context.
  """

  @doc """
  Generate a link.
  """
  def link_fixture(attrs \\ %{}) do
    {:ok, link} =
      attrs
      |> Enum.into(%{
        name: "some name",
        org_url: "some org_url",
        short_url: "some short_url"
      })
      |> TodoApp.Links.create_link()

    link
  end
end
