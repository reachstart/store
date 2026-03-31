<?php
// Simple router: if request is for API, forward; else serve frontend
$request = $_SERVER['REQUEST_URI'];
if (strpos($request, '/api/') === 0) {
    // Already handled by .htaccess, but we can include a fallback
    $file = __DIR__ . '/backend' . $request;
    if (file_exists($file)) {
        include $file;
    } else {
        http_response_code(404);
        echo "API endpoint not found.";
    }
} else {
    // Serve frontend (default to index.html)
    $file = __DIR__ . '/frontend' . $request;
    if (file_exists($file) && is_file($file)) {
        $ext = pathinfo($file, PATHINFO_EXTENSION);
        $mime = [
            'html' => 'text/html',
            'css' => 'text/css',
            'js' => 'application/javascript',
            'png' => 'image/png',
            'jpg' => 'image/jpeg',
            'jpeg' => 'image/jpeg',
            'gif' => 'image/gif'
        ];
        header('Content-Type: ' . ($mime[$ext] ?? 'application/octet-stream'));
        readfile($file);
    } else {
        // If file not found, serve frontend/index.html (SPA fallback)
        readfile(__DIR__ . '/frontend/index.html');
    }
}
?>