import { mkdir, rename, writeFile } from "node:fs/promises";

const home = process.env.HOME ?? ".";
const modelsDir = `${process.env.XDG_STATE_HOME ?? `${home}/.local/state`}/opencode/models`;

export default {
  id: "assisted-by-trailer",
  async setup(ctx: any) {
    const written = new Map<string, string>();

    await ctx.session.hook("context", async (event: any) => {
      const model = event.model;
      if (
        typeof model?.providerID !== "string" ||
        typeof model?.id !== "string"
      )
        return;

      const sessionID = event.sessionID;
      const ref = `${model.providerID}/${model.id}`.replace(/[\r\n]/g, "");
      if (written.get(sessionID) === ref) return;
      written.set(sessionID, ref);

      await mkdir(modelsDir, { recursive: true });
      const file = `${modelsDir}/${sessionID}`;
      await writeFile(`${file}.tmp`, ref);
      await rename(`${file}.tmp`, file);
    });
  },
};
