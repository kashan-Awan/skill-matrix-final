import { NextRequest, NextResponse } from 'next/server';
import dbConnect from '@/lib/mongodb';
import { UserModel } from '@/lib/models/User';
import Admin from '@/lib/models/Admin';
import Manager from '@/lib/models/Manager';
import { hashPassword } from '@/lib/bcrypt';

export async function POST(req: NextRequest) {
  try {
    await dbConnect();
    const { email, newPassword, role } = await req.json();
    if (!email || !newPassword || !role) {
      return NextResponse.json({ success: false, message: 'Email, new password, and role are required.' }, { status: 400 });
    }

    let user = null;
    let model = null;
    if (role === 'admin') model = Admin;
    else if (role === 'manager') model = Manager;
    else if (role === 'user') model = UserModel;
    else return NextResponse.json({ success: false, message: 'Invalid role.' }, { status: 400 });

    user = await model.findOne({ email: email.toLowerCase() });
    if (!user) {
      return NextResponse.json({ success: false, message: 'User not found.' }, { status: 404 });
    }

    user.password = await hashPassword(newPassword);
    await user.save();

    return NextResponse.json({ success: true, message: 'Password updated successfully.' });
  } catch (error) {
    return NextResponse.json({ success: false, message: 'Internal server error', error: error instanceof Error ? error.message : 'Unknown error' }, { status: 500 });
  }
}
