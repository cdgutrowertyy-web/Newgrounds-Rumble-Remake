import assert from "node:assert/strict";
import test from "node:test";
import { applyDamage, getPlatforms, makeFighter, stepFighter } from "../src/physics.js";

const fighterDefinition = {
  speed: 8,
  jumpSpeed: 15,
  maxJumps: 2,
};
const neutral = { left: false, right: false, jump: false };

test("supports a ground jump and one additional jump in the air", () => {
  const fighter = makeFighter("pico", fighterDefinition, 250, 1);
  const platforms = getPlatforms(960);

  stepFighter(fighter, { ...neutral, jump: true }, platforms);
  assert.equal(fighter.jumpsUsed, 1);
  assert.ok(fighter.vy < 0);

  stepFighter(fighter, neutral, platforms);
  stepFighter(fighter, { ...neutral, jump: true }, platforms);
  assert.equal(fighter.jumpsUsed, 2);

  stepFighter(fighter, neutral, platforms);
  stepFighter(fighter, { ...neutral, jump: true }, platforms);
  assert.equal(fighter.jumpsUsed, 2);
});

test("landing on a raised platform resets the jump count", () => {
  const fighter = makeFighter("pico", fighterDefinition, 270, 1);
  fighter.y = 332;
  fighter.vy = 4;
  fighter.grounded = false;
  fighter.jumpsUsed = 2;

  stepFighter(fighter, neutral, getPlatforms(960));

  assert.equal(fighter.grounded, true);
  assert.equal(fighter.jumpsUsed, 0);
  assert.equal(fighter.y, 333);
});

test("knockback increases with the target's accumulated damage", () => {
  const target = makeFighter("hank", fighterDefinition, 400, -1);
  const source = { attackFacing: 1 };
  target.invulnerable = 0;

  assert.equal(applyDamage(target, source, 10, 4, 4), true);
  const firstKnockback = target.vx;
  target.invulnerable = 0;
  target.hitCooldown = 0;
  target.vx = 0;

  assert.equal(applyDamage(target, source, 10, 4, 4), true);
  assert.ok(target.vx > firstKnockback);
});
