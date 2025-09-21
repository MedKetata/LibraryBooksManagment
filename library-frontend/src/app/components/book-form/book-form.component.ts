import { Component } from '@angular/core';
import { Inject, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { MAT_DIALOG_DATA, MatDialogRef } from '@angular/material/dialog';
import { Book } from '../../models/Book';
import { Author } from '../../models/Author';
import { AuthorService } from '../../services/author.service';
import { startWith, map } from 'rxjs/operators';

@Component({
  selector: 'app-book-form',
  templateUrl: './book-form.component.html',
  styleUrls: ['./book-form.component.css']
})
export class BookFormComponent implements OnInit {

  bookForm!: FormGroup;
  authors: Author[] = [];
  filteredAuthors: Author[] = [];
  backendError: string | null = null;

  constructor(
    private fb: FormBuilder,
    private authorService: AuthorService,
    private dialogRef: MatDialogRef<BookFormComponent>,
    @Inject(MAT_DIALOG_DATA) public data: any
  ) {}

  ngOnInit(): void {
    this.bookForm = this.fb.group({
      title: [this.data?.title || '', Validators.required],
      year: [
        this.data?.year || '',
        [
          Validators.required,
          Validators.min(1000),
          Validators.max(new Date().getFullYear())
        ]
      ],
      author_id: [this.data?.author_id || '', Validators.required],
      authorName: [this.data?.author?.name || '', Validators.required]
    });

    this.loadAuthors();

    if (this.data?.backendError) {
      this.backendError = this.data.backendError;
    }

    this.bookForm.get('authorName')?.valueChanges
      .pipe(startWith(''))
      .subscribe(value => {
        this.filterAuthors(value || '');
      });
  }

  loadAuthors() {
    this.authorService.getAll().subscribe(authors => {
      this.authors = authors;
      this.filteredAuthors = authors;
    });
  }

  filterAuthors(value: string) {
    const filterValue = value.toLowerCase();
    this.filteredAuthors = this.authors.filter(author =>
      author.name.toLowerCase().includes(filterValue)
    );
  }

  onAuthorSelected(authorName: string) {
    const author = this.authors.find(a => a.name === authorName);
    if (author) {
      this.bookForm.patchValue({ author_id: author.id });
    }
  }

  onSubmit() {
    if (this.bookForm.valid) {
      const { title, year, author_id } = this.bookForm.value;
      this.dialogRef.close({ title, year, author_id });
    }
  }

}
