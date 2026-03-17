import React from 'react'

const page = () => {
    return (
        <div>
            <h2 className='text-2xl font-bold mb-4'>Tổng quan</h2>
            <div className='grid gap-4 grid-cols-1 md:grid-cols-3'>
                <div className="bg-white p-4 rounded shadow border">
                    <h3>Doanh thu</h3>
                    <p className="text-2xl font-bold">100 tỷ</p>
                </div>

                {/* Card 2 */}
                <div className="bg-white p-4 rounded shadow border">
                    <h3>Đơn hàng</h3>
                    <p className="text-2xl font-bold">50 đơn</p>
                </div>

                {/* Card 3 */}
                <div className="bg-white p-4 rounded shadow border">
                    <h3>Khách hàng</h3>
                    <p className="text-2xl font-bold">1000 người</p>
                </div>
            </div>
        </div>
    )
}

export default page