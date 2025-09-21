<?php

namespace App\Http\Controllers;

use App\Models\Book;
use Illuminate\Http\Request;

class BookController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        //return Book::with('author')->get();
    $page = $request->get('page', 0) + 1;
    $size = $request->get('size', 5);

    $books = Book::with('author')
            ->orderBy('created_at', 'desc') 
            ->paginate($size, ['*'], 'page', $page);
    return response()->json($books);
    }

    /**
     * Store a newly created resource in storage.
     */
   public function store(Request $request){
    $request->validate([
        'title'     => [
            'required',
            'string',
            'max:255',
            function ($attribute, $value, $fail) use ($request) {
                if (\App\Models\Book::where('title', $value)
                                    ->where('author_id', $request->author_id)
                                    ->exists()) {
                    $fail("Le livre '{$value}' existe déjà pour cet auteur.");
                }
            }
        ],
        'year'      => 'required|integer|min:1000|max:' . date('Y'),
        'author_id' => 'required|exists:authors,id',
    ], [
        'author_id.exists' => "L'auteur choisi n'existe pas."
    ]);

    $book = Book::create($request->all());

    return response()->json($book->load('author'), 201);
}


    /**
     * Display the specified resource.
     */
    public function show( $id)
    {
        $book = Book::with('author')->findOrFail($id);
        return response()->json($book);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id){
    $book = Book::findOrFail($id);

    $request->validate([
        'title'     => [
            'sometimes',
            'required',
            'string',
            'max:255',
            function ($attribute, $value, $fail) use ($request, $book) {
                if (\App\Models\Book::where('title', $value)
                                    ->where('author_id', $request->author_id ?? $book->author_id)
                                    ->where('id', '!=', $book->id)
                                    ->exists()) {
                    $fail("Le livre '{$value}' existe déjà pour cet auteur.");
                }
            }
        ],
        'year'      => 'sometimes|required|integer|min:1000|max:' . date('Y'),
        'author_id' => 'sometimes|required|exists:authors,id',
    ]);

    $book->update($request->all());

    return response()->json($book->load('author'));
}


    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $book = Book::findOrFail($id);
        $book->delete();

        return response()->json(['message' => 'Livre supprimé avec succès']);
    }
}
