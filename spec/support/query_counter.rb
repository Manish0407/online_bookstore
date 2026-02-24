module QueryCounter
  def count_queries(&block)
    count = 0

    callback = ->(_name, _start, _finish, _id, payload) {
      unless payload[:name] == "SCHEMA"
        count += 1
      end
    }

    ActiveSupport::Notifications.subscribed(callback, "sql.active_record", &block)

    count
  end
end
