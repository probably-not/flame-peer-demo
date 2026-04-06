defmodule FlamePeerDemoTest do
  use ExUnit.Case
  doctest FlamePeerDemo

  test "code loaded" do
    assert Code.loaded?(FlamePeerDemo)
  end
end
