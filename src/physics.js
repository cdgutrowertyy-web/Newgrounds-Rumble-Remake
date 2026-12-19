export const WORLD_HEIGHT = 540;
export const GROUND_Y = 420;
export const BLAST_MARGIN = 70;
const SCHOOL_SCALE_WIDTH = 650;

export function makeFighter(id, definition, x, facing, aiControlled = false) {
  return {
    id,
    definition,
    x,
    y: GROUND_Y,
    vx: 0,
    vy: 0,
    facing,
    grounded: true,
    jumpsUsed: 0,
    jumpWasDown: false,
    damage: 0,
    stocks: 3,
    invulnerable: 55,
    hitstun: 0,
    hitCooldown: 0,
    attackTimer: 0,
    attackCooldown: 0,
    attackHit: false,
    attackType: "",
    attackFacing: facing,
    hitFacing: facing,
    hitEffectTimer: 0,
    specialCooldown: 0,
    respawnTimer: 0,
    aiControlled,
  };
}

export function getPlatforms(width) {
  const scale = width / SCHOOL_SCALE_WIDTH;
  return [
    { x: 0, y: GROUND_Y, width: SCHOOL_SCALE_WIDTH * scale, height: 18, ground: true },
    { x: 47 * scale, y: 304, width: 128 * scale, height: 13 },
    { x: 29 * scale, y: 182, width: 253 * scale, height: 13 },
    { x: 450 * scale, y: 189, width: 122 * scale, height: 13 },
  ];
}

export function stepFighter(fighter, controls, platforms) {
  if (fighter.respawnTimer > 0) {
    fighter.respawnTimer -= 1;
    fighter.jumpWasDown = controls.jump;
    return;
  }

  if (fighter.invulnerable > 0) fighter.invulnerable -= 1;
  if (fighter.hitstun > 0) fighter.hitstun -= 1;
  if (fighter.hitCooldown > 0) fighter.hitCooldown -= 1;
  if (fighter.hitEffectTimer > 0) fighter.hitEffectTimer -= 1;
  if (fighter.attackCooldown > 0) fighter.attackCooldown -= 1;
  if (fighter.specialCooldown > 0) fighter.specialCooldown -= 1;
  if (fighter.attackTimer > 0) fighter.attackTimer -= 1;

  const previousFoot = fighter.y;
  const direction = Number(controls.right) - Number(controls.left);

  if (fighter.hitstun <= 0) {
    if (direction !== 0) {
      fighter.facing = direction;
      fighter.vx += direction * 0.8;
      fighter.vx = Math.max(-fighter.definition.speed, Math.min(fighter.definition.speed, fighter.vx));
    } else if (fighter.grounded) {
      fighter.vx *= 0.82;
      if (Math.abs(fighter.vx) < 0.15) fighter.vx = 0;
    }
  } else {
    fighter.vx *= 0.99;
  }

  if (controls.jump && !fighter.jumpWasDown && fighter.jumpsUsed < fighter.definition.maxJumps) {
    fighter.vy = -fighter.definition.jumpSpeed;
    fighter.grounded = false;
    fighter.jumpsUsed += 1;
  }
  fighter.jumpWasDown = controls.jump;

  fighter.x += fighter.vx;
  fighter.y += fighter.vy;
  fighter.vy += fighter.grounded ? 0.65 : 1;
  fighter.grounded = false;

  for (const platform of platforms) {
    const withinX = fighter.x + 14 > platform.x && fighter.x - 14 < platform.x + platform.width;
    if (withinX && fighter.vy >= 0 && previousFoot <= platform.y && fighter.y >= platform.y) {
      fighter.y = platform.y;
      fighter.vy = 0;
      fighter.grounded = true;
      fighter.jumpsUsed = 0;
    }
  }
}

export function applyDamage(target, source, amount, force, verticalForce) {
  if (target.invulnerable > 0 || target.respawnTimer > 0 || target.stocks <= 0) return false;

  target.damage += amount;
  const percentMultiplier = 1 + target.damage / 100;
  target.vx += source.attackFacing * force * percentMultiplier;
  target.vy = -verticalForce * percentMultiplier;
  target.grounded = false;
  target.hitstun = Math.min(42, 13 + Math.floor(target.damage / 5));
  target.hitCooldown = 11;
  target.hitFacing = source.attackFacing;
  target.hitEffectTimer = 12;
  target.invulnerable = 5;
  return true;
}

export function isKnockedOut(fighter, width) {
  return (
    fighter.x < -BLAST_MARGIN ||
    fighter.x > width + BLAST_MARGIN ||
    fighter.y < -BLAST_MARGIN ||
    fighter.y > WORLD_HEIGHT + BLAST_MARGIN
  );
}
