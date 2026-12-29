module.exports = {
  apps: [{
    name: "ticketing-backend",
    script: "./index.js",
    watch: true,
    ignore_watch: ["uploads", "knowledge", "node_modules", "[\/\\]\./"],
    env: {
      NODE_ENV: "production",
    }
  }]
}
