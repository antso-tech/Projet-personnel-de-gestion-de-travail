import express from "express"
import jwt from "jsonwebtoken"
import bcrypt from "bcryptjs"
import pool from "../../database.mjs"
//import {jwtTokens} from "../utils/jwt-helpers.mjs"

const routeur = express.Router();

routeur.post('/login', async (req, res) => {
    try{
        const{email, password} = req.body;
        const users = await pool.query('SELECT * FROM WORK_USER where email = $1',[email]);
        if(users.rows.length === 0) 
            return res.status(401).json({error : "Email incorrect"})
        const checkPassword = bcrypt.compare(password, users.rows[0].user_password);
        if (!checkPassword) return res.status(401).json({error : "password incorrect"})
        res.status(200).json({message : "succes !"})


    }catch(error){
        res.status(500).json({error : error})

    }

})

export default routeur