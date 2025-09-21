<?php

namespace App\Http\Controllers;

use App\Models\Author;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class AuthorController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index() {
        return Author::all();
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request){
    $request->validate([
        'name' => 'required|unique:authors,name|max:255'
    ], [
        'name.unique' => "L'auteur {$request->name} existe déjà."
    ]);

    $author = Author::create([
        'name' => $request->name
    ]);
    
    return response()->json($author, 201);
}



    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        $author = Author::with('books')->findOrFail($id);
        return response()->json($author);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
       $author = Author::findOrFail($id);

        $request->validate([
            'name' => 'required|unique:authors,name,' . $author->id . '|max:255'
        ]);

        $author->update([
            'name' => $request->name
        ]);

        return response()->json($author);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $author = Author::findOrFail($id);
        $author->delete();

        return response()->json(['message' => 'Auteur et ses livres supprimés avec succès']);
    }
}
