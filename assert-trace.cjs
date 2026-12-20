module.exports = function(output) {
  try {
    const events = JSON.parse(output);
    return Array.isArray(events) && events.length > 0 &&
      events.at(-1)?.type === 'done' &&
      events.slice(0,-1).every(event => event.type === 'delta');
  } catch { return false; }
};
