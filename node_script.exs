Mix.install([{:handoff, path: "~/coding/handoff"}])

defmodule Codec do
  require Logger

  def serialize(data, source_node, target_node) do
    if source_node == target_node do
      Logger.info("==============\nskipping serialization\n==============")
      data
    else
      Logger.info("==============\nserializing\n==============")
      :erlang.term_to_binary(data)
    end
  end

  def deserialize(data, source_node, target_node) do
    if source_node == target_node do
      Logger.info("==============\nskipping deserialization\n==============")
      data
    else
      Logger.info("==============\ndeserializing\n==============")
      :erlang.binary_to_term(data)
    end
  end
end
