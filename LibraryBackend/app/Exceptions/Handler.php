<?php

namespace App\Exceptions;

use Illuminate\Foundation\Exceptions\Handler as ExceptionHandler;
use Illuminate\Validation\ValidationException;

use Throwable;

class Handler extends ExceptionHandler
{
    /**
     * The list of the inputs that are never flashed to the session on validation exceptions.
     *
     * @var array<int, string>
     */
    protected $dontFlash = [
        'current_password',
        'password',
        'password_confirmation',
    ];

    /**
     * Register the exception handling callbacks for the application.
     */
    public function register(): void
    {
        $this->reportable(function (Throwable $e) {
            //
        });
    }

 public function render($request, Throwable $exception){
    if ($exception instanceof \Illuminate\Validation\ValidationException) {
        $errors = $exception->errors();
        
        // Récupérer le premier message peu importe le champ
        $firstError = collect($errors)->flatten()->first();

        return response()->json([
            'status' => 'error',
            'message' => $firstError ?? 'Erreur de validation',
        ], 422);
    }

    return parent::render($request, $exception);
}
}
