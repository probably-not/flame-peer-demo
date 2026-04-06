defmodule FlamePeerDemo.MixProject do
  use Mix.Project

  @version "0.1.0"

  def project do
    [
      app: :flame_peer_demo,
      version: @version,
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      releases: releases(@version)
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger, :xmerl],
      mod: {FlamePeerDemo.Application, []}
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:flame, "~> 0.5.0"},
      {:flame_peer, github: "probably-not/flame-peer"}
    ]
  end

  defp releases(version) do
    [
      flame_peer_demo: [
        version: version,
        include_executables_for: [:unix],
        steps: [:assemble, :tar],
        applications: [
          flame_peer_demo: :permanent
        ]
      ]
    ]
  end
end
