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
    sprite: new URL("../decompiled/sprites/DefineSprite_3811_characters/2.png", import.meta.url),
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
    specialKind: "rush",
    sprite: new URL("../decompiled/sprites/DefineSprite_3811_characters/11.png", import.meta.url),
  },
};

const ASSET_URLS = {
  school: new URL("../decompiled/sprites/DefineSprite_254_bg6/1.png", import.meta.url),
  schoolForeground: new URL("../decompiled/sprites/DefineSprite_253_schoolFG/1.png", import.meta.url),
  jump: new URL("../decompiled/sounds/53_jumpSound.mp3", import.meta.url),
  hit: new URL("../decompiled/sounds/57_hit3.mp3", import.meta.url),
  ko: new URL("../decompiled/sounds/68_deathPico.mp3", import.meta.url),
};

function loadImage(url) {
  const image = new Image();
  image.src = url.href;
  return image.decode().then(() => image);
}

function prepareSprite(source, removeRedBackdrop = false) {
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
      const red = pixels.data[offset];
      const green = pixels.data[offset + 1];
      const blue = pixels.data[offset + 2];

      if (removeRedBackdrop && (y >= 279 || (red > 150 && green < 115 && Math.abs(green - blue) < 22))) {
        pixels.data[offset + 3] = 0;
      }

      if (pixels.data[offset + 3] > 16) {
        left = Math.min(left, x);
        top = Math.min(top, y);
        right = Math.max(right, x);
        bottom = Math.max(bottom, y);
      }
    }
  }

  if (right < left || bottom < top) {
    throw new Error("Fighter sprite has no visible pixels.");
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

export async function loadAssets() {
  const [school, schoolForeground, picoSource, hankSource] = await Promise.all([
    loadImage(ASSET_URLS.school),
    loadImage(ASSET_URLS.schoolForeground),
    loadImage(FIGHTERS.pico.sprite),
    loadImage(FIGHTERS.hank.sprite),
  ]);

  return {
    school,
    schoolForeground,
    fighters: {
      pico: prepareSprite(picoSource, true),
      hank: prepareSprite(hankSource),
    },
    sounds: {
      jump: ASSET_URLS.jump.href,
      hit: ASSET_URLS.hit.href,
      ko: ASSET_URLS.ko.href,
    },
  };
}
