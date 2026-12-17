const http = require('node:http');

const server = http.createServer((req, res) => {
  res.end('Hello from my DevOps project!');
});

server.listen(3000, () => console.log('Running on http://localhost:3000'));
