import jwt, { sign } from 'jsonwebtoken';

const jwtTokens = ({user_id, user_name, user_email}) => {
    const user = {user_id, user_name, user_email}
    const accesToken = jwt.sign(user, process.env.MY_SECRET_KEY,{expiresIn:'60s'});
  
    return ({accesToken})


}
export default jwtTokens