const http = require("node:http");
const { addTax, formatLkr } = require("./prices");

const port = Number(process.env.PORT || 3000);
http
  .createServer((req, res) => {
    if (req.url === "/health") {
      res.writeHead(200, { "content-type": "application/json" });
      return res.end(JSON.stringify({ status: "ok", version: process.env.APP_VERSION || "dev" }));
    }
    res.writeHead(200, { "content-type": "text/plain" });
    res.end(`DevOps plan with tax: ${formatLkr(addTax(998, 18))}\n`);
  })
  .listen(port, () => console.log(`listening on :${port}`));
