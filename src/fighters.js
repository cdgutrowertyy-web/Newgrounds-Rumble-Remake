export const FIGHTERS = {
  pico: {
    name: "PICO",
    color: "#f05c32",
    speed: 8,
    jumpSpeed: 15,
    maxJumps: 2,
    quickDamage: 7,
    quickForce: 4.2,
    specialDamage: 13,
    specialForce: 7.2,
    specialKind: "projectile",
    specialSpeed: 12,
  },
  hank: {
    name: "HANK",
    color: "#dce2e7",
    speed: 5,
    jumpSpeed: 16,
    maxJumps: 2,
    quickDamage: 8,
    quickForce: 4.6,
    specialDamage: 15,
    specialForce: 8.2,
    specialKind: "projectile",
    specialSpeed: 10,
  },
};

const FIGHTER_ANIMATIONS = {
  pico: {
    idle: [1233, [1, 5, 9, 13, 17, 21, 25]],
    run: [1283, [1, 5, 9, 13, 17, 21, 25]],
    jump: [1283, [5, 9, 13, 17]],
    fall: [1233, [9, 13, 17, 21]],
    attack: [1261, [1, 5, 8, 12, 16, 20, 23]],
    special: [1233, [13, 17, 21]],
    hurt: [1261, [5, 12, 23]],
  },
  hank: {
    idle: [2800, [1, 2, 4, 8, 12]],
    run: [2800, [1, 2, 8, 12, 16]],
    jump: [2800, [16, 17, 18, 19]],
    fall: [2800, [20, 21, 22, 23]],
    attack: [2800, [3, 4, 5, 8, 34]],
    special: [2800, [12, 16, 20, 21]],
    hurt: [2800, [30]],
  },
};

const ASSET_URLS = {
  school: new URL("../decompiled/sprites/DefineSprite_254_bg6/1.png", import.meta.url),
  schoolForeground: new URL("../decompiled/sprites/DefineSprite_253_schoolFG/1.png", import.meta.url),
  projectile: new URL("../decompiled/sprites/DefineSprite_164_fastBullet/1.png", import.meta.url),
  jump: new URL("../decompiled/sounds/53_jumpSound.mp3", import.meta.url),
  hit: new URL("../decompiled/sounds/57_hit3.mp3", import.meta.url),
  ko: new URL("../decompiled/sounds/68_deathPico.mp3", import.meta.url),
};

const HIT_SPARK_FRAMES = [1, 3, 5, 7, 9, 11, 13, 15, 17];
const MUZZLE_FLASH_FRAMES = [1, 5, 9, 13, 17, 20];
const SPRITE_FOLDERS = {
  4708: "DefineSprite_4708_shotgunFlare",
  4755: "DefineSprite_4755_redSparks",
};

function loadImage(url) {
  const image = new Image();
  image.src = url.href;
  return image.decode().then(() => image);
}

function prepareSprite(source, assetName = "asset") {
  const sourceCanvas = document.createElement("canvas");
  sourceCanvas.width = source.naturalWidth;
  sourceCanvas.height = source.naturalHeight;
  const sourceContext = sourceCanvas.getContext("2d", { willReadFrequently: true });
  sourceContext.drawImage(source, 0, 0);

  const pixels = sourceContext.getImageData(0, 0, sourceCanvas.width, sourceCanvas.height);
  let left = sourceCanvas.width;
  let top = sourceCanvas.height;
  let right = 0;
  let bottom = 0;

  for (let y = 0; y < sourceCanvas.height; y += 1) {
    for (let x = 0; x < sourceCanvas.width; x += 1) {
      const offset = (y * sourceCanvas.width + x) * 4;

      if (pixels.data[offset + 3] > 16) {
        left = Math.min(left, x);
        top = Math.min(top, y);
        right = Math.max(right, x);
        bottom = Math.max(bottom, y);
      }
    }
  }

  if (right < left || bottom < top) {
    throw new Error(`Sprite ${assetName} has no visible pixels.`);
  }

  sourceContext.putImageData(pixels, 0, 0);
  const padding = 3;
  const cropX = Math.max(0, left - padding);
  const cropY = Math.max(0, top - padding);
  const cropWidth = Math.min(sourceCanvas.width - cropX, right - left + padding * 2 + 1);
  const cropHeight = Math.min(sourceCanvas.height - cropY, bottom - top + padding * 2 + 1);
  const sprite = document.createElement("canvas");
  sprite.width = cropWidth;
  sprite.height = cropHeight;
  sprite.getContext("2d").drawImage(sourceCanvas, cropX, cropY, cropWidth, cropHeight, 0, 0, cropWidth, cropHeight);
  return sprite;
}

function loadSpriteFrame(spriteId, frame) {
  const folder = SPRITE_FOLDERS[spriteId] ?? `DefineSprite_${spriteId}`;
  const url = new URL(`../decompiled/sprites/${folder}/${frame}.png`, import.meta.url);
  return loadImage(url).then((image) => prepareSprite(image, `${folder}/${frame}.png`));
}

async function loadAnimationSet(animations) {
  const cache = new Map();
  const loadCachedFrame = (spriteId, frame) => {
    const key = `${spriteId}:${frame}`;
    if (!cache.has(key)) cache.set(key, loadSpriteFrame(spriteId, frame));
    return cache.get(key);
  };

  return Object.fromEntries(
    await Promise.all(
      Object.entries(animations).map(async ([state, [spriteId, frames]]) => [
        state,
        await Promise.all(frames.map((frame) => loadCachedFrame(spriteId, frame))),
      ]),
    ),
  );
}

export async function loadAssets() {
  const [school, schoolForeground, projectileSource, fighters, hitSparks, muzzleFlashes] = await Promise.all([
    loadImage(ASSET_URLS.school),
    loadImage(ASSET_URLS.schoolForeground),
    loadImage(ASSET_URLS.projectile),
    Promise.all(
      Object.entries(FIGHTER_ANIMATIONS).map(async ([fighter, animations]) => [
        fighter,
        await loadAnimationSet(animations),
      ]),
    ).then(Object.fromEntries),
    Promise.all(HIT_SPARK_FRAMES.map((frame) => loadSpriteFrame(4755, frame))),
    Promise.all(MUZZLE_FLASH_FRAMES.map((frame) => loadSpriteFrame(4708, frame))),
  ]);

  return {
    school,
    schoolForeground,
    fighters,
    projectile: prepareSprite(projectileSource),
    muzzleFlashes,
    hitSparks,
    sounds: {
      jump: ASSET_URLS.jump.href,
      hit: ASSET_URLS.hit.href,
      ko: ASSET_URLS.ko.href,
    },
  };
}
