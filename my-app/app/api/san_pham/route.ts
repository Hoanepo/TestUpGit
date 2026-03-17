import { NextResponse } from "next/server";
import { z } from "zod";
import { prisma } from "../../../lib/prisma";

// POST /api/users
export async function POST(request: Request) {
  try {
    const data = await request.json();

    // ✅ Validate dữ liệu đầu vào
    const UserSchema = z.object({
      email: z.string().email("Email không hợp lệ"),
      name: z.string()
        .min(3, "Tên tối thiểu 3 ký tự")
        .max(190, "Tên tối đa 190 ký tự"),

        
    });

    const result = UserSchema.safeParse(data);

    // ❌ Nếu dữ liệu sai → trả về lỗi 400
    if (!result.success) {
      return NextResponse.json(
        { message: "Dữ liệu không hợp lệ", errors: result.error.issues },
        { status: 400 }
      );
    }

    // ✅ Tạo user
   const newUser = await prisma.user.create({
  data: {
    email: result.data.email,
    name: result.data.name,
  
   
  }
});
    // ✅ Trả kết quả
    return NextResponse.json(newUser, { status: 201 });

  } catch (error) {
    console.error("Lỗi khi tạo user:", error);
    return NextResponse.json(
      { message: "Không thể tạo user", error },
      { status: 500 }
    );
  }
}

// GET /api/users
export async function GET() {
  const users = await prisma.user.findMany();
  return NextResponse.json(users);
}
