defmodule Fnx.DSA do
  defstruct [:name, :age, :email, :is_admin]
  def d_list_num do [1,2,3,4,5,6,7,8,9,10] end
  def d_str do "hello" end
  def d_map do %{name: "user", age: 23, email: "test@test.com", is_admin: false} end

  def update(user, attrs \\ %{}) do
    struct(user, Map.merge(%{name: "user", age: 23, email: "test@test.com", is_admin: false}, Map.from_struct(user) |> Map.merge(attrs))) #Fnx.DSA.update(%Fnx.DSA{name: "user", age: 23, email: "test@test.com", is_admin: false}, %{name: "user2", age: 24, email: "test2@test.com", is_admin: true})
  end

  def new(name, age, email, is_admin) do
    %__MODULE__{name: name, age: age, email: email, is_admin: is_admin} #Fnx.DSA.new("user", 23, "test@test.com", false)
  end

  def to_string(user) do
    "#{user.name} is #{user.age} years old and has email #{user.email} and is admin #{user.is_admin}" #Fnx.DSA.to_string(%Fnx.DSA{name: "user", age: 23, email: "test@test.com", is_admin: false})
  end

  def is_admin?(user) do
    user.is_admin #Fnx.DSA.is_admin?(%Fnx.DSA{name: "user", age: 23, email: "test@test.com", is_admin: false})
  end

  def d_reverse(list) do
    Enum.reverse(list) #Fnx.DSA.d_reverse([2,32,3,67,8,99])
  end

  def d_uniq(list) do
    Enum.uniq(list) #Fnx.DSA.d_uniq([2,32,3,67,8,99])
  end

  def ds_reverse(str) do
    String.reverse(str) #Fnx.DSA.ds_reverse("hello")
  end

  def d_contains(list, element) do
    Enum.member?(list, element) # Fnx.DSA.d_contains([2,32,3,67,8,99], 3)
  end

  def d_chunk(list, size) do
    Enum.chunk_every(list, size) # Fnx.DSA.d_chunk([2,32,3,67,8,99], 2)
  end

  def d_shuffle(list) do
    Enum.shuffle(list) # Fnx.DSA.d_shuffle([2,32,3,67,8,99])
  end

  def d_map(list, func) do
    Enum.map(list, func) # Fnx.DSA.d_map([2,32,3,67,8,99], fn x -> x * 2 end)
  end

  def d_filter(list, func) do
    Enum.filter(list, func) # Fnx.DSA.d_filter([2,32,3,67,8,99], fn x -> x > 10 end)
  end

end
