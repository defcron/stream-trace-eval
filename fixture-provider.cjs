module.exports = class FixtureProvider {
  id() { return 'stream-fixture'; }
  async callApi(prompt) {
    const events = [{type:'delta',text:'hello'}];
    if (!prompt.includes('incomplete')) events.push({type:'done'});
    return {output:JSON.stringify(events)};
  }
};
