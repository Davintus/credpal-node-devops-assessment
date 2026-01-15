const express = require('express');
const app = express();

app.use(express.json());

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'healthy' });
  });

app.get('/status', (req, res) => {
  res.status(200).json({
    uptime: process.uptime(),
    timestamp: new Date()
  });
});

app.post('/process', (req, res) => {
  res.status(200).json({
    message: 'Processing complete',
    input: req.body
  });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`App running on port ${PORT}`);
});

