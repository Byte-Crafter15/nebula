defmodule NebulaChat.Bots.Bot do
  @callback handle_message(map()) :: any()

  defmacro __using__(_opts) do
    quote do
      @behaviour NebulaChat.Bots.Bot

      def start_link(room) do
        pid = spawn_link(fn -> loop(room) end)
        {:ok, pid}
      end

      defp loop(room) do
        receive do
          {:message, msg} ->
            handle_message(%{room: room, message: msg})
            loop(room)
        end
      end
    end
  end
end
