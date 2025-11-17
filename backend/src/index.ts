import express from "express";
import cors from "cors";
import dotenv from "dotenv";

dotenv.config();

const app = express();

// middlewares globeaux
app.use(cors());
app.use(express.json());

// Route de test
app.get("/get/", (_, res)=>{
    res.json({message: "Api de vérifications"});
})

const PORT = process.env.PORT || 5000;

app.listen(PORT, ()=>{
    console.log(`Votre app est disponible sur le port http://localhost:${PORT}`)
})