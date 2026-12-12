'use strict';

const LEVELS = ['operational', 'degraded', 'outage'];

function worstLevel(services) {
  return services.reduce((worst, s) => Math.max(worst, LEVELS.indexOf(s.level)), 0);
}

function summarize(services) {
  const overall = LEVELS[worstLevel(services)];
  const affected = services.filter((s) => s.level !== 'operational').map((s) => s.name);
  return { overall, affected };
}

module.exports = { LEVELS, summarize };
