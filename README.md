# Usage Rings for T3 Code
Usage Rings is a T3 custom frontend plugin forked from [Minimal Usage Display](https://github.com/juliobsz/minimal-usage-display) by juliobsz. It shows individual Claude and Codex accounts, monthly spend caps, and hides exhausted rings until their limits reset. The original project and this fork use the [MIT license](LICENSE).

## Add the plugin to your frontend
Give your T3 agent this request from your custom frontend repository:

> Add https://github.com/jcklpe/usage-rings-t3-plugin.git as the Git submodule `plugins/usage-rings`. Run `bash plugins/usage-rings/apply.sh /path/to/t3-source` before compiling the matching T3 web frontend. The plugin includes the original Minimal Usage Display patch, so apply the stack once. Verify the build and record the submodule pin.

The plugin applies its patches in filename order. It can be used in a custom frontend alongside other plugins.
