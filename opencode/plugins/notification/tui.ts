import { spawn } from "node:child_process"
import { Plugin } from "@opencode/plugin/tui"

export default Plugin.define({
  id: "notification",
  setup(context) {
    const ring = () => {
      try {
        spawn("pw-play", ["~/.config/opencode/plugins/notification/ding.wav"], {
            stdio: "ignore",
        })
        process.stdout.write("\x07")
      } catch {}
    }
    const stops = [
      context.data.on("session.execution.succeeded", (event) => {
        if (context.data.session.root(event.data.sessionID) !== event.data.sessionID) return
        ring()
      }),
      context.data.on("session.execution.failed", ring),
      context.data.on("permission.asked", ring),
    ]
    return () => stops.forEach((stop) => stop())
  },
})
