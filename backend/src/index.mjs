import express from "express";
import userRouter from "./routes/signup.router.mjs"
import authRouter from "./routes/auth.routeur.mjs";

const app = express();

const port = process.env.PORT || 3000;

app.use(express.json())

app.use("/api/auth",userRouter);
app.use("/api/auth",authRouter)


app.listen(port, () => {
    console.log("running at port : " + port);
    
})
 

