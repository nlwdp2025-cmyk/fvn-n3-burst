const http = require('http');
http.createServer((q, r) => { r.end(JSON.stringify({ ok: true, provider: 'komuta', node: 'n3', ts: Date.now() })); }).listen(process.env.PORT || 8080);
