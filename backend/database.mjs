import pg from "pg";
const { Pool } = pg

const pool = new Pool({
    user : process.env.DB_USERNAME || "postgres",
    host: process.env.DB_HOST || "localhost",
    database : process.env.DB_NAME || "personnal_work_managment",
    password : process.env.DB_PASSWORD || "ntsoa",
    port : process.env.DB_PORT || 5432

})

export default pool

