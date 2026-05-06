defmodule NebulaChat.Chat.Room do
  use GenServer

  # ─────────────── API ───────────────

  def start_link(name) do
    GenServer.start_link(__MODULE__, %{name: name, messages: []}, name: via(name))
  end
  def send_message(room, user, msg) do
    GenServer.cast(via(room), {:message, user, msg})
  end

  def get_messages(room) do
    GenServer.call(via(room), :get_messages)
  end

  # ─────────────── SERVER ───────────────

  def init(state) do
    {:ok, state}
  end

  def handle_cast({:message, user, msg}, state) do
    new_msg = %{user: user, msg: msg}

    IO.puts("[#{user}] #{msg}")

    parsed =
      if String.starts_with?(msg, "!") do
        [cmd | args] =
          msg
          |> String.trim_leading("!")
          |> String.split(" ")

        %{type: :command, cmd: cmd, args: args, user: user}
      else
        %{type: :message, msg: msg, user: user}
      end

    NebulaChat.Bots.BotManager.dispatch(state.name, parsed)

    {:noreply, %{state | messages: [new_msg | state.messages]}}
  end

  def handle_call(:get_messages, _from, state) do
    {:reply, Enum.reverse(state.messages), state}
  end

  # ─────────────── Registry ───────────────

  defp via(name) do
    {:global, {:room, name}}
  end
end
