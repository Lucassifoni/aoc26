defmodule Aoc26.D1.Solve do
  @behaviour Aoc26.Day

  def input() do
    Aoc26.input_lines(__DIR__)
  end

  defp get_list(sort_dir) do
    input()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, v} -> v end, sort_dir)
  end

  defp solve(dir) do
    get_list(dir)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, prod -> prod * k end)
  end

  def part_1(), do: solve(:desc)
  def part_2(), do: solve(:asc)
end
