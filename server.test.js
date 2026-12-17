const test = require('node:test');
const assert = require('node:assert');
const server = require('./server');

test('home page returns the greeting', async () => {
  await new Promise((resolve) => server.listen(0, resolve));
  const { port } = server.address();

  const res = await fetch(`http://localhost:${port}`);
  assert.strictEqual(res.status, 200);
  assert.strictEqual(await res.text(), 'Hello from my DevOps project!');

  server.close();
});
