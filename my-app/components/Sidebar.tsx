import Link from 'next/link'
import React from 'react'

const menuDate = [ // mảng tên và đường link
    { name: 'Tổng quan', href: '/dashboard' },
    { name: 'Sản phẩm', href: '/dashboard/products' },
    { name: 'Đơn hàng', href: '/dashboard/orders' },
    { name: 'Khách hàng', href: '/dashboard/customers' },
    { name: 'Cấu hình', href: '/dashboard/settings' },
]

const Sidebar = () => {
  return (
    <div className='flex h-full flex-col bg-slate-900 text-white w-64'>
        {/* logo */}
        <div className='flex h-16 items-center justify-center border-b border-slate-700'>
            <h1 className='text-xl font-bold uppercase tracking-wider'>Shop Hoadeptrai</h1>
        </div>
        {/* navigation links*/}
        <nav className='flex-1 px-2 py-4 space-y-2'>
            {menuDate.map((item)=>(
                <a
                    className='group flex items-center rounded-md px-3 py-2 text-sm font-medium hover:bg-slate-800 hover:text-white transition-colors'
                    key={item.name}
                    href={item.href}
                >
                {item.name}
                </a>
            ))}
{/* học khúc này */}
        </nav>

        <div className="border-t border-slate-700 p-4">
        <button className="w-full rounded-md bg-red-600 py-2 text-sm font-medium hover:bg-red-700 transition">
          Đăng xuất
        </button>
      </div>
    </div>
  )
}

export default Sidebar