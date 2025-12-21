import express from "express"
import pool from "../../database.mjs"
import bcrypt from "bcryptjs";

const router = express.Router();

router.get('/', async(req, res) => {
    try {
        const user = await pool.query('SELECT * FROM WORK_USER');
        res.json({users : user.rows})
    } catch (error) {
        res.status(500).json({error : error.message})
        
    }
})

router.post('/signup', async (req, res) => {
    try{
        const hashedPassword = await bcrypt.hash(req.body.password, 10);
        const newUser = await pool.query('INSERT INTO WORK_USER (firstname, lastname, username, email, password) VALUES ($1, $2, $3, $4, $5) RETURNING *', [req.body.firstname,req.body.lastname, req.body.username, req.body.email, hashedPassword ]);
        res.json({users: newUser.rows[0]})

    }catch(error){
        res.status(500).json({error : error.message})
    }
})

export default router