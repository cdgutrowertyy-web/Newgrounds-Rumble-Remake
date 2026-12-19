import { FIGHTERS } from "./fighters.js";
import {
  GROUND_Y,
  applyDamage,
  getPlatforms,
  isKnockedOut,
  makeFighter,
  stepFighter,
} from "./physics.js";

const PLAYER_SPAWN_RATIO = 0.29;
const OPPONENT_SPAWN_RATIO = 0.71;

export class Game {
  constructor(width, assets) {
    this.width = width;
    this.assets = assets;
    this.tick = 0;
    this.projectiles = [];
    this.aiControl = { left: false, right: false, jump: false, attack: false, special: false };
    this.aiDecisionIn = 0;
    this.winner = null;
    this.reset();
  }

  reset() {
    this.player = makeFighter("pico", FIGHTERS.pico, this.width * PLAYER_SPAWN_RATIO, 1);
    this.opponent = makeFighter("hank", FIGHTERS.hank, this.width * OPPONENT_SPAWN_RATIO, -1, true);
    this.player.y = GROUND_Y;
    this.opponent.y = GROUND_Y;
    this.projectiles = [];
    this.winner = null;
    this.aiDecisionIn = 0;
    this.aiControl = { left: false, right: false, jump: false, attack: false, special: false };
  }

  resize(width) {
    if (this.width <= 0) return;
    const ratio = width / this.width;
    this.player.x *= ratio;
    this.opponent.x *= ratio;
    for (const projectile of this.projectiles) projectile.x *= ratio;
    this.width = width;
  }

  step(playerControls) {
    this.tick += 1;
    if (this.winner) return;

    const platforms = getPlatforms(this.width);
    this.chooseAIControls();
    this.updateActions(this.player, playerControls);
    this.updateActions(this.opponent, this.aiControl);

    if (this.player.respawnTimer <= 0) {
      this.player.facing = this.opponent.x < this.player.x ? -1 : 1;
    }
    if (this.opponent.respawnTimer <= 0 && this.opponent.hitstun <= 0) {
      this.opponent.facing = this.player.x < this.opponent.x ? -1 : 1;
    }

    const playerJumped = playerControls.jump && !this.player.jumpWasDown && this.player.jumpsUsed < this.player.definition.maxJumps;
    const opponentJumped = this.aiControl.jump && !this.opponent.jumpWasDown && this.opponent.jumpsUsed < this.opponent.definition.maxJumps;
    stepFighter(this.player, playerControls, platforms);
    stepFighter(this.opponent, this.aiControl, platforms);
    if (playerJumped || opponentJumped) this.playSound("jump");
    this.resolveMelee(this.player, this.opponent);
    this.resolveMelee(this.opponent, this.player);
    this.updateProjectiles();
    this.checkKnockouts();
    this.updateWinner();
  }

  chooseAIControls() {
    this.aiDecisionIn -= 1;
    if (this.aiDecisionIn > 0 || this.opponent.respawnTimer > 0 || this.winner) {
      this.aiControl.attack = false;
      this.aiControl.special = false;
      this.aiControl.jump = false;
      return;
    }

    this.aiDecisionIn = 8;
    const ai = this.opponent;
    const target = this.player;
    const dx = target.x - ai.x;
    const dy = target.y - ai.y;
    const distance = Math.abs(dx);
    const direction = Math.sign(dx);
    this.aiControl.left = distance > 57 && direction < 0;
    this.aiControl.right = distance > 57 && direction > 0;
    this.aiControl.jump = ai.grounded && ((dy < -55 && distance < 190) || (Math.random() < 0.055 && distance < 130));
    this.aiControl.attack = false;
    this.aiControl.special = false;

    if (distance < 90 && Math.abs(dy) < 90 && ai.attackCooldown <= 0 && Math.random() < 0.3) {
      this.aiControl.attack = true;
      this.aiControl.left = false;
      this.aiControl.right = false;
    } else if (distance >= 90 && distance < 235 && ai.specialCooldown <= 0 && Math.random() < 0.12) {
      this.aiControl.special = true;
    }
  }

  updateActions(fighter, controls) {
    if (fighter.respawnTimer > 0 || fighter.stocks <= 0 || this.winner) return;

    if (controls.attack && fighter.attackCooldown <= 0) {
      fighter.attackType = "quick";
      fighter.attackTimer = 15;
      fighter.attackCooldown = 27;
      fighter.attackHit = false;
      fighter.attackFacing = fighter.facing;
    }

    if (controls.special && fighter.specialCooldown <= 0) {
      fighter.attackType = "special";
      fighter.attackTimer = fighter.definition.specialKind === "projectile" ? 9 : 22;
      fighter.specialCooldown = 115;
      fighter.attackHit = false;
      fighter.attackFacing = fighter.facing;

      if (fighter.definition.specialKind === "projectile") {
        this.projectiles.push({
          owner: fighter,
          x: fighter.x + fighter.facing * 28,
          y: fighter.y - 47,
          vx: fighter.facing * 12,
          life: 75,
          damage: fighter.definition.specialDamage,
          force: fighter.definition.specialForce,
        });
      } else {
        fighter.vx = fighter.facing * 9;
      }
    }
  }

  resolveMelee(source, target) {
    if (
      source.attackTimer < 5 ||
      source.attackTimer > 11 ||
      source.attackHit ||
      source.respawnTimer > 0 ||
      target.respawnTimer > 0 ||
      target.hitCooldown > 0
    ) return;

    const distance = (target.x - source.x) * source.attackFacing;
    const verticalDistance = Math.abs((target.y - 35) - (source.y - 35));
    const reach = source.attackType === "special" ? 89 : 68;
    if (distance < 4 || distance > reach || verticalDistance > 72) return;

    const special = source.attackType === "special";
    if (source.definition.specialKind === "projectile" && special) return;

    source.attackHit = applyDamage(
      target,
      source,
      special ? source.definition.specialDamage : source.definition.quickDamage,
      special ? source.definition.specialForce : source.definition.quickForce,
      special ? 7.5 : 4.3,
    );
    if (source.attackHit) this.playSound("hit");
  }

  updateProjectiles() {
    this.projectiles = this.projectiles.filter((projectile) => {
      const target = projectile.owner === this.player ? this.opponent : this.player;
      projectile.x += projectile.vx;
      projectile.life -= 1;
      const overlaps = Math.abs(projectile.x - target.x) < 25 && Math.abs(projectile.y - (target.y - 38)) < 45;
      if (overlaps && target.hitCooldown <= 0 && target.respawnTimer <= 0) {
        const hit = applyDamage(target, projectile.owner, projectile.damage, projectile.force, 7.2);
        if (hit) this.playSound("hit");
        return false;
      }
      return projectile.life > 0 && projectile.x > -45 && projectile.x < this.width + 45;
    });
  }

  checkKnockouts() {
    for (const fighter of [this.player, this.opponent]) {
      if (fighter.stocks <= 0 || fighter.respawnTimer > 0 || !isKnockedOut(fighter, this.width)) continue;
      fighter.stocks -= 1;
      fighter.respawnTimer = fighter.stocks > 0 ? 85 : 0;
      fighter.damage = fighter.stocks > 0 ? Math.max(0, fighter.damage - 35) : fighter.damage;
      fighter.vx = 0;
      fighter.vy = 0;
      fighter.attackTimer = 0;
      fighter.invulnerable = 125;
      this.projectiles = this.projectiles.filter((projectile) => projectile.owner !== fighter);
      if (fighter.stocks > 0) {
        fighter.x = this.width * (fighter === this.player ? PLAYER_SPAWN_RATIO : OPPONENT_SPAWN_RATIO);
        fighter.y = GROUND_Y;
      }
      this.playSound("ko");
    }
  }

  updateWinner() {
    if (this.player.stocks <= 0) this.winner = "HANK";
    if (this.opponent.stocks <= 0) this.winner = "PICO";
  }

  playSound(name) {
    const audio = new Audio(this.assets.sounds[name]);
    audio.volume = name === "ko" ? 0.4 : 0.28;
    audio.play().catch((error) => {
      console.warn(`Could not play the ${name} sound.`, error);
    });
  }
}
