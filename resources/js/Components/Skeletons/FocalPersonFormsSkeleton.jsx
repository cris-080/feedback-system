export default function FocalPersonFormsSkeleton() {
    return (
        <div className="max-w-7xl mx-auto space-y-6 pb-10 animate-pulse">
            {/* Header Banner */}
            <div className="bg-white p-6 rounded-xl shadow-sm border border-gray-200 space-y-2.5">
                <div className="flex items-center gap-2.5">
                    <div className="h-5 w-5 bg-gray-200 rounded"></div>
                    <div className="h-5 w-56 bg-gray-200 rounded"></div>
                </div>
                <div className="h-4 w-96 max-w-full bg-gray-100 rounded"></div>
            </div>

            {/* Active Deployment Kit Card */}
            <div className="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                <div className="bg-[#009639]/80 px-6 py-4">
                    <div className="h-5 w-48 bg-white/30 rounded"></div>
                </div>

                <div className="p-6">
                    <div className="space-y-4 max-w-2xl">
                        <div className="h-5 w-44 bg-gray-200 rounded"></div>
                        <div className="space-y-2">
                            <div className="h-3.5 w-full bg-gray-100 rounded"></div>
                            <div className="h-3.5 w-5/6 bg-gray-100 rounded"></div>
                        </div>
                        <div className="flex flex-col sm:flex-row gap-3 pt-2">
                            <div className="flex-1 h-12 bg-gray-200 rounded-xl"></div>
                            <div className="flex-1 h-12 bg-gray-100 border border-gray-200 rounded-xl"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
}