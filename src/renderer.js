import { GROUND_Y, WORLD_HEIGHT, getPlatforms } from "./physics.js";

export class Renderer {
  constructor(canvas, assets) {
    this.canvas = canvas;
    this.context = canvas.getContext("2d");
    this.assets = assets;
    this.width = (WORLD_HEIGHT * 16) / 9;
    this.height = WORLD_HEIGHT;
    this.dpr = 1;
  }

  resize() {
    this.dpr = Math.min(window.devicePixelRatio || 1, 2);
    this.canvas.width = Math.max(1, Math.round(this.canvas.clientWidth * this.dpr));
    this.canvas.height = Math.max(1, Math.round(this.canvas.clientHeight * this.dpr));
    return this.width;
  }

  draw(game) {
    const context = this.context;
    context.setTransform(this.canvas.width / this.width, 0, 0, this.canvas.height / this.height, 0, 0);
    context.clearRect(0, 0, this.width, this.height);
    this.drawBackground();
    this.drawPlatforms(game.width);
    this.drawFighter(game.player);
    this.drawFighter(game.opponent);
    this.drawProjectiles(game.projectiles);
    this.drawHud(game);
  }

  drawBackground() {
    const context = this.context;
    const image = this.assets.school;
    const scale = Math.max(this.width / image.width, this.height / image.height);
    const drawWidth = image.width * scale;
    const drawHeight = image.height * scale;
    context.drawImage(image, (this.width - drawWidth) / 2, (this.height - drawHeight) / 2, drawWidth, drawHeight);
    context.fillStyle = "rgba(12, 14, 24, 0.18)";
    context.fillRect(0, 0, this.width, this.height);

    if (this.width > 680) {
      const foreground = this.assets.schoolForeground;
      context.globalAlpha = 0.78;
      context.drawImage(foreground, 14, GROUND_Y - 70, 72, 74);
      context.globalAlpha = 1;
    }
  }

  drawPlatforms(width) {
    const context = this.context;
    const platforms = getPlatforms(width);
    for (const platform of platforms) {
      if (platform.ground) {
        context.fillStyle = "#242735d9";
        context.fillRect(platform.x, platform.y, platform.width, 20);
        context.fillStyle = "#d9d3bb";
        context.fillRect(platform.x, platform.y, platform.width, 4);
        context.fillStyle = "#a4473d";
        for (let x = platform.x + 20; x < platform.x + platform.width; x += 88) {
          context.fillRect(x, platform.y + 8, 24, 2);
        }
        continue;
      }

      context.fillStyle = "#17182280";
      context.fillRect(platform.x + 4, platform.y + 7, platform.width, platform.height);
      context.fillStyle = "#825b4b";
      context.fillRect(platform.x, platform.y, platform.width, platform.height);
      context.fillStyle = "#d5b18a";
      context.fillRect(platform.x, platform.y, platform.width, 4);
      context.fillStyle = "#442f35";
      context.fillRect(platform.x, platform.y + platform.height - 3, platform.width, 3);
      context.strokeStyle = "#d5b18a80";
      context.lineWidth = 1;
      context.beginPath();
      context.moveTo(platform.x + platform.width * 0.35, platform.y + 4);
      context.lineTo(platform.x + platform.width * 0.35, platform.y + platform.height - 3);
      context.moveTo(platform.x + platform.width * 0.68, platform.y + 4);
      context.lineTo(platform.x + platform.width * 0.68, platform.y + platform.height - 3);
      context.stroke();
    }
  }

  drawFighter(fighter) {
    if (fighter.stocks <= 0 || fighter.respawnTimer > 0) return;
    if (fighter.invulnerable > 0 && Math.floor(fighter.invulnerable / 5) % 2 === 0) return;

    const context = this.context;
    const state = this.getFighterState(fighter);
    const frames = this.assets.fighters[fighter.id][state];
    const frameRate = state === "idle" ? 7 : state === "run" ? 11 : 15;
    const sprite = frames[Math.floor(performance.now() / (1000 / frameRate)) % frames.length];
    const moving = fighter.grounded && Math.abs(fighter.vx) > 1;
    const bob = moving ? Math.sin(performance.now() / 55) * 3 : Math.sin(performance.now() / 210) * 1.8;
    const attackLean = fighter.attackTimer > 0 ? fighter.attackFacing * (state === "special" ? 3 : 8) : 0;
    const drawHeight = fighter.id === "pico" ? 112 : 104;
    const drawWidth = drawHeight * (sprite.width / sprite.height);
    const airborneTilt = fighter.grounded ? 0 : fighter.vy < 0 ? -0.08 : 0.12;
    const hitTilt = fighter.hitstun > 0 ? fighter.hitFacing * 0.18 : 0;
    const movementTilt = moving ? 0.07 : 0;
    const attackTilt = state === "attack" ? 0.11 : 0;

    context.fillStyle = "#11131b70";
    context.beginPath();
    context.ellipse(fighter.x, GROUND_Y - 1, 25, 6, 0, 0, Math.PI * 2);
    context.fill();

    context.save();
    context.translate(fighter.x + attackLean, fighter.y + bob);
    context.scale(fighter.facing, 1);
    context.rotate(airborneTilt + hitTilt + movementTilt + attackTilt);
    context.filter = fighter.hitEffectTimer > 7 ? "brightness(1.8)" : "none";
    context.drawImage(sprite, -drawWidth / 2, -drawHeight, drawWidth, drawHeight);
    context.filter = "none";

    if (state === "special" && fighter.attackTimer > 0) {
      if (fighter.id === "pico") this.drawPicoWeapon(context);
      context.globalAlpha = Math.min(1, fighter.attackTimer / 4);
      context.shadowColor = "#ffd76a";
      context.shadowBlur = 18;
      const flash = this.assets.muzzleFlashes[Math.floor((10 - fighter.attackTimer) / 2) % this.assets.muzzleFlashes.length];
      context.drawImage(flash, 30, -67, 38, 32);
    }
    context.restore();

    if (fighter.hitEffectTimer > 0) this.drawHitEffect(fighter);
  }

  getFighterState(fighter) {
    if (fighter.hitstun > 0) return "hurt";
    if (fighter.attackTimer > 0) return fighter.attackType === "special" ? "special" : "attack";
    if (!fighter.grounded) return fighter.vy < 0 ? "jump" : "fall";
    return Math.abs(fighter.vx) > 1 ? "run" : "idle";
  }

  drawPicoWeapon(context) {
    context.save();
    context.fillStyle = "#30333b";
    context.strokeStyle = "#f4d18c";
    context.lineWidth = 1.5;
    context.beginPath();
    context.moveTo(20, -48);
    context.lineTo(44, -48);
    context.lineTo(44, -41);
    context.lineTo(30, -41);
    context.lineTo(28, -34);
    context.lineTo(22, -35);
    context.lineTo(24, -42);
    context.lineTo(20, -43);
    context.closePath();
    context.fill();
    context.stroke();
    context.restore();
  }

  drawHitEffect(fighter) {
    const frame = this.assets.hitSparks[Math.floor((12 - fighter.hitEffectTimer) / 2) % this.assets.hitSparks.length];
    const size = 58;
    this.context.save();
    this.context.globalAlpha = Math.min(1, fighter.hitEffectTimer / 4);
    this.context.drawImage(frame, fighter.x - size / 2, fighter.y - 64, size, size);
    this.context.restore();
  }

  drawProjectiles(projectiles) {
    const context = this.context;
    for (const projectile of projectiles) {
      context.save();
      context.translate(projectile.x, projectile.y);
      context.scale(Math.sign(projectile.vx), 1);
      context.shadowColor = "#ffb43d";
      context.shadowBlur = 12;
      context.drawImage(this.assets.projectile, -17, -8, 34, 16);
      context.restore();
    }
  }

  drawHud(game) {
    const context = this.context;
    const compact = this.width < 630;
    const margin = compact ? 12 : 26;
    const panelWidth = Math.min(compact ? this.width * 0.41 : 264, 264);
    const panelY = 16;

    this.drawFighterPanel(context, game.player, margin, panelY, panelWidth, false);
    this.drawFighterPanel(context, game.opponent, this.width - margin - panelWidth, panelY, panelWidth, true);

    context.textAlign = "center";
    context.font = `900 ${compact ? 11 : 14}px Arial, sans-serif`;
    context.fillStyle = "#fff";
    context.shadowColor = "#000";
    context.shadowBlur = 5;
    context.fillText("PICO'S SCHOOL", this.width / 2, compact ? 91 : 27);
    context.shadowBlur = 0;

    if (game.tick < 300) {
      context.font = `700 ${compact ? 9 : 11}px Arial, sans-serif`;
      context.fillStyle = "#ffffffbd";
      context.fillText("← → / A D  ·  SPACE прыжок  ·  J удар  ·  K спец", this.width / 2, this.height - 18);
    }

    if (game.winner) {
      context.fillStyle = "#070910c9";
      context.fillRect(0, 0, this.width, this.height);
      context.textAlign = "center";
      context.fillStyle = "#f4c754";
      context.font = `900 ${Math.min(44, this.width * 0.09)}px Impact, Arial, sans-serif`;
      context.fillText(`${game.winner} ПОБЕДИЛ!`, this.width / 2, this.height / 2 - 7);
      context.fillStyle = "#fff";
      context.font = "700 14px Arial, sans-serif";
      context.fillText("Enter или ↻ — сыграть ещё раз", this.width / 2, this.height / 2 + 28);
    }
  }

  drawFighterPanel(context, fighter, x, y, width, rightAligned) {
    const align = rightAligned ? "right" : "left";
    const textX = rightAligned ? x + width : x;
    const accent = fighter.definition.color;
    const barY = y + 31;

    context.fillStyle = "#11131bd9";
    context.beginPath();
    context.roundRect(x, y, width, 64, 10);
    context.fill();
    context.fillStyle = accent;
    context.fillRect(x + 2, y + 2, width - 4, 4);
    context.textAlign = align;
    context.fillStyle = "#fff";
    context.font = `900 ${Math.min(20, width * 0.085)}px Impact, Arial, sans-serif`;
    context.fillText(fighter.definition.name, textX - (rightAligned ? 10 : 10), y + 25);
    context.fillStyle = "#f1c84f";
    context.font = `900 ${Math.min(24, width * 0.1)}px Impact, Arial, sans-serif`;
    context.fillText(`${Math.floor(fighter.damage)}%`, textX - (rightAligned ? 10 : 10), y + 52);

    const barX = rightAligned ? x + 10 : x + width - 80;
    const stockY = y + 14;
    for (let stock = 0; stock < 3; stock += 1) {
      const circleX = rightAligned ? x + 18 + stock * 14 : x + width - 18 - stock * 14;
      context.fillStyle = stock < fighter.stocks ? accent : "#ffffff35";
      context.beginPath();
      context.arc(circleX, stockY, 5, 0, Math.PI * 2);
      context.fill();
    }
    context.fillStyle = "#ffffff26";
    context.fillRect(barX, barY, 68, 6);
    const damageWidth = Math.min(68, (fighter.damage / 200) * 68);
    context.fillStyle = accent;
    context.fillRect(rightAligned ? barX + 68 - damageWidth : barX, barY, damageWidth, 6);
  }
}
