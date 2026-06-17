const express = require("express");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

const words = [
  {
    id: "1",
    word: "Apple",
    meaning: "A fruit",
    translation: "Manzana",
  },
  {
    id: "2",
    word: "Beautiful",
    meaning: "Pleasing to look at",
    translation: "Hermosa",
  },
  {
    id: "3",
    word: "Dog",
    meaning: "Domestic animal",
    translation: "Perro",
  },
  {
    id: "4",
    word: "Water",
    meaning: "Liquid for drinking",
    translation: "Agua",
  },
];

app.get("/words", (req, res) => {
  res.json(words);
});

app.listen(3000, () => {
  console.log("Server running on port 3000");
});