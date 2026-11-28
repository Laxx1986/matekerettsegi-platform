import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

export function levelLabel(level: "kozep" | "emelt") {
  return level === "kozep" ? "Középszint" : "Emelt szint";
}
