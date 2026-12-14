import slugify from "slugify";

export function reportKey(title) {
  return slugify(title, { lower: true, strict: true });
}
