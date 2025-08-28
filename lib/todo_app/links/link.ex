defmodule TodoApp.Links.Link do
  use Ecto.Schema
  import Ecto.Changeset

  schema "links" do
    field :name, :string
    field :org_url, :string
    field :short_url, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(link, attrs) do
    link
    |> cast(attrs, [:name, :org_url, :short_url])
    |> validate_required([:name, :org_url])
    |> validate_url(:org_url)
  end

  defp validate_url(changeset, field) do
    validate_change(changeset, field, fn :org_url, url ->
      cond do
        is_nil(url) or url == "" ->
          []
        String.match?(url, ~r/^https?:\/\//) ->
          []
        true ->
          [{field, "must be a valid URL starting with http:// or https://"}]
      end
    end)
  end
end
