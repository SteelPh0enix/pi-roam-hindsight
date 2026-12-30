import assert from "node:assert/strict";
import { it } from "node:test";
import { hindsightPlugin } from "../plugin.ts";

it("declares the Hindsight plugin name", () => {
	assert.equal(hindsightPlugin.name, "steelph0enix.hindsight");
});
