var express = require('express');
const db = require('../database/database');
var router = express.Router();

router.get('/', function(req, res, next) {
  
  db.query(
    `SELECT * FROM games`,
    (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      res.status(200).send(result)
    }
  )
});

router.post('/cart', function(req, res, next) {
  
  const data = req.body

  db.query(
    `INSERT INTO cart (username, game_id) VALUES ('${data.username}', '${data.gameId}')`,
    (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      else res.status(200).send(result)
    }
  )
});

router.get('/cart', function(req, res, next) {
  
    const username = req.query.username;
    if (!username) {
        return res.status(400).send({ message: 'username query parameter required' });
    }

    db.query(
      `SELECT * FROM games WHERE id IN (SELECT game_id FROM cart WHERE username = ${username})`,
      (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      else{
          res.status(200).send(result)
        }
      }
    )
});

router.delete('/cart', function(req, res, next) {
  
    const username = req.query.username;
    const game_id = req.query.gameid;

    if (!username && !game_id) {
        return res.status(400).send({ message: 'username query parameter required' });
    }

    db.query(
      `DELETE FROM cart WHERE username = ${username} AND game_id = ${game_id}`,
      (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      else{
          res.status(200).send(result)
        }
      }
    )
});

router.post('/review', function(req, res, next) {
  
  const data = req.body

  var date = new Date().toISOString().slice(0,10);

  db.query(
    `INSERT INTO reviews (username, game_id, date, review) VALUES ('${data.username}', '${data.gameId}', '${date}', '${data.review}')`,
    (err, result) =>{
      if (err) res.status(500).send({"message": err.message})
      else res.status(200).send(result)
    }
  )
});

router.get('/review', function(req, res, next) {
  
    const game_id = req.query.game_id;

    db.query(
      `SELECT id, username, game_id, DATE_FORMAT(date, '%Y-%m-%d') as date ,review  FROM reviews WHERE game_id = ?`,[
        game_id
      ],
      (err, result) =>{
      if (err) {
        res.status(500).send({"message": err.message})
        console.log("Err fetch rev: ", err.message)
      }
      else{
          res.status(200).send(result)
        }
      }
    )
});

module.exports = router;
