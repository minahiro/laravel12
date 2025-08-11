<?php

use Illuminate\Support\Facades\Route;

// ルート: ホームページ
Route::get('/', function () {
    return view('welcome');
});

// /test 文字列を返す
Route::get('/test', function () {
    return 'test';
});
