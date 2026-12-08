import "dotenv/config";
import express from "express";
import cors from "cors";
import { testConnection } from "./database.js";
import userRoute from "./routes/userroute.js";

const app = express();

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use("/api/users", userRoute);

app.listen(5000, async () => {
  console.log("Nicho jelek");
  await testConnection();
});

  

  
