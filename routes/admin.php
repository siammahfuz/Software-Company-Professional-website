<?php

use App\Http\Controllers\Admin\ActivityLogController;
use App\Http\Controllers\Admin\AuthController;
use App\Http\Controllers\Admin\BlogCategoryController;
use App\Http\Controllers\Admin\BlogPostController;
use App\Http\Controllers\Admin\DashboardController;
use App\Http\Controllers\Admin\FaqController;
use App\Http\Controllers\Admin\MediaController;
use App\Http\Controllers\Admin\MessageController;
use App\Http\Controllers\Admin\NewsletterController;
use App\Http\Controllers\Admin\PageController;
use App\Http\Controllers\Admin\ProfileController;
use App\Http\Controllers\Admin\ProjectCategoryController;
use App\Http\Controllers\Admin\ProjectController;
use App\Http\Controllers\Admin\RoleController;
use App\Http\Controllers\Admin\ServiceController;
use App\Http\Controllers\Admin\SettingController;
use App\Http\Controllers\Admin\TeamMemberController;
use App\Http\Controllers\Admin\TestimonialController;
use App\Http\Controllers\Admin\UserController;
use Illuminate\Support\Facades\Route;

Route::prefix('admin')->name('admin.')->group(function () {
    Route::middleware('guest.admin')->group(function () {
        Route::get('login', [AuthController::class, 'showLogin'])->name('login');
        Route::post('login', [AuthController::class, 'login'])
            ->middleware('throttle:5,1')->name('login.attempt');
    });

    Route::post('logout', [AuthController::class, 'logout'])->middleware('auth')->name('logout');

    Route::middleware('admin')->group(function () {
        Route::get('/', [DashboardController::class, 'index'])->middleware('can:dashboard.view')->name('dashboard');

        Route::get('profile', [ProfileController::class, 'edit'])->name('profile.edit');
        Route::put('profile', [ProfileController::class, 'update'])->name('profile.update');

        Route::middleware('can:services.manage')->group(function () {
            Route::resource('services', ServiceController::class)->except('show');
        });

        Route::middleware('can:projects.manage')->group(function () {
            Route::resource('projects', ProjectController::class)->except('show');
            Route::delete('projects/{project}/images/{image}', [ProjectController::class, 'destroyImage'])->name('projects.images.destroy');
            Route::resource('project-categories', ProjectCategoryController::class)->except(['show', 'create', 'edit']);
        });

        Route::middleware('can:team.manage')->group(function () {
            Route::resource('team', TeamMemberController::class)->except('show')->parameters(['team' => 'team']);
        });

        Route::middleware('can:testimonials.manage')->group(function () {
            Route::resource('testimonials', TestimonialController::class)->except('show');
        });

        Route::middleware('can:faqs.manage')->group(function () {
            Route::resource('faqs', FaqController::class)->except('show');
        });

        Route::middleware('can:blog.manage')->group(function () {
            Route::resource('blog', BlogPostController::class)->except('show')->parameters(['blog' => 'post']);
            Route::resource('blog-categories', BlogCategoryController::class)->except(['show', 'create', 'edit']);
        });

        Route::middleware('can:pages.manage')->group(function () {
            Route::resource('pages', PageController::class)->except('show');
        });

        Route::middleware('can:media.manage')->group(function () {
            Route::get('media', [MediaController::class, 'index'])->name('media.index');
            Route::post('media', [MediaController::class, 'store'])->name('media.store');
            Route::delete('media/{media}', [MediaController::class, 'destroy'])->name('media.destroy');
        });

        Route::middleware('can:messages.manage')->group(function () {
            Route::get('messages', [MessageController::class, 'index'])->name('messages.index');
            Route::get('messages/export', [MessageController::class, 'export'])->name('messages.export');
            Route::get('messages/{message}', [MessageController::class, 'show'])->name('messages.show');
            Route::patch('messages/{message}/status', [MessageController::class, 'updateStatus'])->name('messages.status');
            Route::delete('messages/{message}', [MessageController::class, 'destroy'])->name('messages.destroy');
        });

        Route::middleware('can:subscribers.manage')->group(function () {
            Route::get('newsletter', [NewsletterController::class, 'index'])->name('newsletter.index');
            Route::get('newsletter/export', [NewsletterController::class, 'export'])->name('newsletter.export');
            Route::delete('newsletter/{subscriber}', [NewsletterController::class, 'destroy'])->name('newsletter.destroy');
        });

        Route::middleware('can:settings.manage')->group(function () {
            Route::get('settings', [SettingController::class, 'index'])->name('settings.index');
            Route::put('settings', [SettingController::class, 'update'])->name('settings.update');
            Route::post('settings/social', [SettingController::class, 'storeSocial'])->name('settings.social.store');
            Route::put('settings/social/{social}', [SettingController::class, 'updateSocial'])->name('settings.social.update');
            Route::delete('settings/social/{social}', [SettingController::class, 'destroySocial'])->name('settings.social.destroy');
        });

        Route::middleware('can:users.manage')->group(function () {
            Route::resource('users', UserController::class)->except('show');
            Route::resource('roles', RoleController::class)->except('show');
        });

        Route::middleware('can:activity.view')->group(function () {
            Route::get('activity', [ActivityLogController::class, 'index'])->name('activity.index');
        });
    });
});
