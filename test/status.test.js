'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { summarize } = require('../src/status');

test('all operational', () => {
  const result = summarize([{ name: 'api', level: 'operational' }]);
  assert.deepEqual(result, { overall: 'operational', affected: [] });
});

test('worst level wins and affected services are listed', () => {
  const result = summarize([
    { name: 'api', level: 'degraded' },
    { name: 'db', level: 'outage' },
    { name: 'web', level: 'operational' },
  ]);
  assert.deepEqual(result, { overall: 'outage', affected: ['api', 'db'] });
});
