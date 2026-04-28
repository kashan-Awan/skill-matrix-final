// scripts/list_users.js
const mongoose = require('mongoose');
require('dotenv').config({ path: '../.env.local' });

const userSchema = new mongoose.Schema({
  email: String,
  password: String,
  role: String,
});

const User = mongoose.model('User', userSchema, 'users');

async function main() {
  await mongoose.connect(process.env.MONGODB_URI, { useNewUrlParser: true, useUnifiedTopology: true });
  const users = await User.find({}, { email: 1, password: 1, role: 1, _id: 0 });
  console.log(users);
  await mongoose.disconnect();
}

main().catch(err => { console.error(err); process.exit(1); });
