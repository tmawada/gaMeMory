var express = require('express');
const db = require('../database/database');
var router = express.Router();

/* GET users listing. */
router.get('/', function(req, res, next) {
  
  db.query(
    `SELECT * FROM users`,
    (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      res.status(200).send(result)
    }
  )
});

router.post('/login', function(req, res, next) {
  
  const data = req.body

  db.query(
    `SELECT * FROM users WHERE username = '${data.username}' AND password = '${data.password}'`,
    (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      else if (result.length === 0) res.status(401).send({message: "Invalid credentials"})
      else res.status(200).send(result)
    }
  )
});

router.post('/register', function(req, res, next) {
  const data = req.body

  db.query(
    `INSERT INTO users (username, password) VALUES ('${data.username}', '${data.password}')`,
    (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      else res.status(200).send(result)
    }
  )
});

module.exports = router;
