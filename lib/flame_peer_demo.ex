defmodule FlamePeerDemo do
  @moduledoc false

  def run_example_task do
    FLAME.call(FlamePeerDemo.Pool, fn ->
      System.cmd("hostname", [])
    end)
  end
end
