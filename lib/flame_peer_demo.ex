defmodule FlamePeerDemo do
  @moduledoc false

  def run_example_task do
    FLAME.call(FlamePeerDemo.Pool, fn ->
      {node(), Application.started_applications()}
    end)
  end
end
