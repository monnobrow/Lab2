defmodule Digits do
  def same_digits?(num) when num < 10, do: false
  def same_digits?(num) do
    digit = rem(num, 10)
    check(div(num, 10), digit)
  end

  defp check(0, _digit), do: true
  defp check(num, digit) do
    if rem(num, 10) != digit do
      false
    else
      check(div(num, 10), digit)
    end
  end

  def main do
    {n, _} = Integer.parse(IO.gets("") |> String.trim())
    process_numbers(n, true)
  end

  defp process_numbers(0, _first) do
    IO.puts("")
  end

  defp process_numbers(n, first) do
    case IO.gets("") do
      :eof ->
        IO.puts(if first, do: "не найдено", else: "")
      line ->
        parts = String.trim(line) |> String.split()
        process_numbers_recursive(parts, n, first)
    end
  end

  defp process_numbers_recursive([], n, first) do
    process_numbers(n, first)
  end

  defp process_numbers_recursive([num_str | rest], n, first) do
    {num, _} = Integer.parse(num_str)
    if same_digits?(num) do
      if not first, do: IO.write(" ")
      IO.write("#{num}")
      process_numbers_recursive(rest, n - 1, false)
    else
      process_numbers_recursive(rest, n - 1, first)
    end
  end
end

Digits.main()