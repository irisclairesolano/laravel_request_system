<?php

use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ServiceRequestController;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\DB;

Route::get('/health/live', function () {
    return response()->json([
        'status' => 'alive',
    ], 200);
})->name('health.live');

Route::get('/health/ready', function () {
    try {
        $connection = config('database.connections.' . config('database.default'));

        if (($connection['driver'] ?? null) === 'mysql') {
            // One direct attempt. Laravel retries refused connections on its own,
            // which made the readiness check take about 8 seconds on Windows.
            $pdo = new \PDO(
                sprintf('mysql:host=%s;port=%s;dbname=%s', $connection['host'], $connection['port'], $connection['database']),
                $connection['username'],
                $connection['password'],
                [\PDO::ATTR_ERRMODE => \PDO::ERRMODE_EXCEPTION, \PDO::ATTR_TIMEOUT => (int) env('DB_CONNECT_TIMEOUT', 3)]
            );
            $pdo->query('SELECT 1');
        } else {
            DB::select('SELECT 1');
        }

        return response()->json([
            'status' => 'ready',
        ], 200);
    } catch (\Throwable $e) {
        return response()->json([
            'status' => 'not_ready',
        ], 503);
    }
})->name('health.ready');

Route::get('/', function () {
    return view('welcome');
});

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/requests', [ServiceRequestController::class, 'index'])->name('requests.index');
    Route::post('/requests', [ServiceRequestController::class, 'store'])->name('requests.store');
    Route::get('/requests/{serviceRequest}', [ServiceRequestController::class, 'show'])->name('requests.show');
    Route::patch('/requests/{serviceRequest}/status', [ServiceRequestController::class, 'updateStatus'])
        ->name('requests.update-status');

    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';
