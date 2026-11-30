defmodule IlluminatiDwbMonitoringBackend.Application do
  use Application

  @impl true
  def start(_type, _args) do
    port =
      case System.get_env("ILLUMINATI_DWB_MONITORING_BACKEND_PORT") do
        nil -> 45_900
        value -> String.to_integer(value)
      end

    children = [
      {IlluminatiDwbMonitoringBackend.HealthServer, port}
    ]

    opts = [strategy: :one_for_one, name: IlluminatiDwbMonitoringBackend.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
