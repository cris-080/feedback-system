export default function DepartmentConfigSkeleton() {
    return (
        <div className="p-8 bg-gray-50 min-h-screen animate-pulse">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* Header Card */}
                <div className="bg-white p-6 rounded-lg shadow-sm border border-gray-200 space-y-2.5">
                    <div className="h-6 w-64 bg-gray-200 rounded"></div>
                    <div className="h-4 w-96 max-w-full bg-gray-100 rounded"></div>
                </div>

                {/* 3-Column Configuration Grid */}
                <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
                    {/* Services & Positions Cards */}
                    {[0, 1].map((cardIdx) => (
                        <div
                            key={cardIdx}
                            className="bg-white rounded-lg shadow-sm border border-gray-200 p-5 flex flex-col h-full"
                        >
                            <div className="flex items-center gap-2 mb-4 border-b border-gray-100 pb-2.5">
                                <div className="h-4 w-4 bg-gray-200 rounded"></div>
                                <div className="h-4 w-36 bg-gray-200 rounded"></div>
                            </div>

                            <div className="flex mb-4 gap-1">
                                <div className="flex-1 h-9 bg-gray-100 rounded-l-md border border-gray-200"></div>
                                <div className="w-16 h-9 bg-gray-200 rounded-r-md"></div>
                            </div>

                            <div className="space-y-2 flex-1">
                                {[0, 1, 2, 3].map((rowIdx) => (
                                    <div
                                        key={rowIdx}
                                        className="flex justify-between items-center bg-gray-50 p-2.5 rounded-md border border-gray-100"
                                    >
                                        <div className="h-4 w-40 bg-gray-200 rounded"></div>
                                        <div className="h-4 w-4 bg-gray-200 rounded"></div>
                                    </div>
                                ))}
                            </div>
                        </div>
                    ))}

                    {/* Service Providers Card */}
                    <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-5 flex flex-col h-full">
                        <div className="flex items-center gap-2 mb-4 border-b border-gray-100 pb-2.5">
                            <div className="h-4 w-4 bg-gray-200 rounded"></div>
                            <div className="h-4 w-36 bg-gray-200 rounded"></div>
                        </div>

                        <div className="mb-4 bg-gray-50 p-3 rounded-md border border-gray-200 space-y-2">
                            <div className="h-9 w-full bg-white rounded-md border border-gray-200"></div>
                            <div className="flex gap-2">
                                <div className="flex-1 h-9 bg-white rounded-md border border-gray-200"></div>
                                <div className="w-16 h-9 bg-gray-200 rounded-md"></div>
                            </div>
                        </div>

                        <div className="space-y-2 flex-1">
                            {[0, 1, 2].map((rowIdx) => (
                                <div
                                    key={rowIdx}
                                    className="flex justify-between items-center bg-gray-50 p-2.5 rounded-md border border-gray-100"
                                >
                                    <div className="space-y-1.5">
                                        <div className="h-4 w-36 bg-gray-200 rounded"></div>
                                        <div className="h-3 w-24 bg-gray-100 rounded"></div>
                                    </div>
                                    <div className="h-4 w-4 bg-gray-200 rounded"></div>
                                </div>
                            ))}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
}