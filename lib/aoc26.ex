defmodule Aoc26 do
  @moduledoc """
  Documentation for `Aoc26`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Aoc26.hello()
      :world

  """
  def hello do
    :world
  end

  def input_lines(dir) do
    File.read!(Path.join(dir, "input"))
    |> String.split("\n")
    |> Enum.filter(&(&1 != ""))
  end
end
