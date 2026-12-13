'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { LEVELS } = require('../src/levels');
const status = require('../src/status');

test('status exports the shared level ordering', () => {
  assert.deepEqual(LEVELS, ['operational', 'degraded', 'outage']);
  assert.strictEqual(status.LEVELS, LEVELS);
});
