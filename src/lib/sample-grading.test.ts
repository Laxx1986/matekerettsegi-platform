import test from "node:test";
import assert from "node:assert/strict";
import { gradeSample, parseHuNumber } from "./sample-grading.ts";

test("magyar számformátumok", () => {
  assert.equal(parseHuNumber(" 36 000 "), 36000);
  assert.equal(parseHuNumber("25,98"), 25.98);
  assert.equal(parseHuNumber("−22"), -22);
  assert.equal(parseHuNumber("1/4"), 0.25);
  assert.equal(parseHuNumber("kb. 3"), null);
});

test("mintafeladatok javítása", () => {
  const list = { expected_answer: { values: ["2", "3"] }, grading_config: { mode: "list", ordered: false } };
  assert.equal(gradeSample("text", list, "3; 2"), true);
  assert.equal(gradeSample("text", list, "2"), false);
  assert.equal(gradeSample("text", list, "2; 2"), false);
  assert.equal(gradeSample("numeric", { expected_answer: { value: 25.98 }, grading_config: { tolerance: 0.01 } }, "25,99"), true);
  assert.equal(gradeSample("numeric", { expected_answer: { value: 0.55 }, grading_config: { tolerance: 0.001 } }, "11/20"), true);
});
