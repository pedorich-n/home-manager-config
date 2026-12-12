import { mkdir, rename, rm, writeFile } from "node:fs/promises";

const home = process.env.HOME ?? ".";
const modelsDir = `${process.env.XDG_STATE_HOME ?? `${home}/.local/state`}/opencode/models`;

export default {
  id: "assisted-by-trailer",
  async setup(ctx: any) {
    const written = new Map<string, string>();

    const write = async (sessionID: string, model: string) => {
      if (written.get(sessionID) === model) return;
      written.set(sessionID, model);
      await mkdir(modelsDir, { recursive: true });
      const file = `${modelsDir}/${sessionID}`;
      await writeFile(`${file}.tmp`, model);
      await rename(`${file}.tmp`, file);
    };

    const remove = async (sessionID: string) => {
      written.delete(sessionID);
      const file = `${modelsDir}/${sessionID}`;
      await Promise.all([
        rm(file, { force: true }),
        rm(`${file}.tmp`, { force: true }),
      ]);
    };

    await ctx.session.hook("context", async (event: any) => {
      if (event.kind !== "primary") return;
      const model = event.model;
      if (
        typeof model?.providerID !== "string" ||
        typeof model?.id !== "string"
      )
        return;
      await write(
        event.sessionID,
        `${model.providerID}/${model.id}`.replace(/[\r\n]/g, ""),
      );
    });

    const controller = new AbortController();
    void (async () => {
      try {
        for await (const event of ctx.event.subscribe({
          types: ["session.status", "session.deleted"],
          signal: controller.signal,
        })) {
          if (event.type === "session.status") {
            if (
              event.data.status.type === "idle" &&
              written.has(event.data.sessionID)
            ) {
              await remove(event.data.sessionID);
            }
          } else if (event.type === "session.deleted") {
            await remove(event.data.sessionID);
          }
        }
      } catch (error) {
        if (!controller.signal.aborted) {
          console.error(
            "assisted-by-trailer: event subscription failed",
            error,
          );
        }
      }
    })();

    return async () => {
      controller.abort();
      await Promise.all([...written.keys()].map(remove));
    };
  },
};
