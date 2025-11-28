const express = require('express');
const cors = require('cors');
const app = express();
const port = 3000;
app.use(cors());
app.use(express.json());
app.get('/', (req, res) => res.status(200).send('Joon Backend Health Check OK'));
app.get('/api/status', (req, res) => {
  res.json({
    service: "Joon ECS Backend",
    status: "Active",
    env: process.env.NODE_ENV || "development"
  });
});
if (require.main === module) {
  app.listen(port, () => console.log(`Server running on port ${port}`));
}
module.exports = app;
