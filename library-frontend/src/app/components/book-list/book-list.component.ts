import { Component, OnInit, ViewChild } from '@angular/core';
import { MatTableDataSource } from '@angular/material/table';
import { MatPaginator, PageEvent } from '@angular/material/paginator';
import { MatDialog } from '@angular/material/dialog';
import { MatSnackBar } from '@angular/material/snack-bar';
import { Book } from '../../models/Book';
import { BookService } from '../../services/book.service';
import { BookFormComponent } from '../book-form/book-form.component';
import { AuthorFormComponent } from '../author-form/author-form.component';
import { AuthorService } from '../../services/author.service';
import { Author } from '../../models/Author';
import { ConfirmComponent } from '../confirm/confirm.component';


@Component({
  selector: 'app-book-list',
  templateUrl: './book-list.component.html',
  styleUrls: ['./book-list.component.css']
})
export class BookListComponent implements OnInit {
  displayedColumns: string[] = ['id', 'title', 'year', 'author', 'actions'];
  dataSource = new MatTableDataSource<Book>([]);
  totalItems = 0;
  pageSize = 5;
  pageIndex = 0;

  @ViewChild(MatPaginator) paginator!: MatPaginator;

  constructor(
    private bookService: BookService,
    private dialog: MatDialog,
    private authorService: AuthorService,
    private snackBar: MatSnackBar
  ) {}

  ngOnInit(): void {
    this.loadBooks();
  }

  loadBooks() {
    this.bookService.getAll(this.pageIndex, this.pageSize).subscribe((res) => {
      this.dataSource.data = res.data;
      this.totalItems = res.total;
    });
  }

  onPageChange(event: PageEvent) {
    this.pageIndex = event.pageIndex;
    this.pageSize = event.pageSize;
    this.loadBooks();
  }

  addBook() {
    const dialogRef = this.dialog.open(BookFormComponent, { data: {} });

    dialogRef.afterClosed().subscribe((newBook: Book | undefined) => {
      if (newBook) {
        this.bookService.create(newBook).subscribe({
          next: (createdBook) => {
            this.loadBooks();
            this.showSuccess('Livre ajouté avec succès ');
          },
          error: (err) => {
            dialogRef.componentInstance.backendError = err.error?.message || 'Erreur serveur';
          }
        });
      }
    });
  }

  updateBook(book: Book) {
    const dialogRef = this.dialog.open(BookFormComponent, { data: { ...book } });

    dialogRef.afterClosed().subscribe((updated: Book | undefined) => {
      if (updated) {
        this.bookService.update(book.id!, updated).subscribe({
          next: () => {
            this.loadBooks();
            this.showSuccess('Livre mis à jour avec succès ! ');
          },
          error: (err) => {
            dialogRef.componentInstance.backendError = err.error?.message || 'Erreur serveur';
          }
        });
      }
    });
  }

  deleteBook(id: number) {
    const dialogRef = this.dialog.open(ConfirmComponent, {
      width: '350px',
      data: { message: 'Voulez-vous vraiment supprimer ce livre ?' }
    });

    dialogRef.afterClosed().subscribe(result => {
      if (result) {
        this.bookService.delete(id).subscribe({
          next: () => {
            this.loadBooks();
            this.snackBar.open('Livre supprimé avec succès ', 'Fermer', {
              duration: 3000,
              horizontalPosition: 'right',
              verticalPosition: 'top',
              panelClass: ['success-snackbar']
            });
          },
          error: (err) => {
            this.snackBar.open(err.error?.message || 'Suppression impossible ', 'Fermer', {
              duration: 3000,
              horizontalPosition: 'right',
              verticalPosition: 'top',
              panelClass: ['error-snackbar']
            });
          }
        });
      }
    });
  }

  addAuthor() {
    const dialogRef = this.dialog.open(AuthorFormComponent, { data: {} });

    dialogRef.afterClosed().subscribe((newAuthor: Author | undefined) => {
      if (newAuthor) {
        this.authorService.create(newAuthor).subscribe({
          next: () => {
            this.showSuccess('Auteur ajouté avec succès ');
          },
          error: (err) => {
            dialogRef.componentInstance.backendError = err.error?.message || 'Erreur serveur';
          }
        });
      }
    });
  }

  private showSuccess(message: string): void {
    this.snackBar.open(message, 'Fermer', {
      duration: 3000,
      horizontalPosition: 'right',
      verticalPosition: 'top',
      panelClass: ['success-snackbar']
    });
  }


}


