import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Author } from '../models/Author';
import { environment } from '../../environments/environment';
@Injectable({
  providedIn: 'root'
})
export class AuthorService {

  private apiUrl = `${environment.apiUrl}/authors`;

  constructor(private http: HttpClient) {}

  getAll(): Observable<Author[]> {
    return this.http.get<Author[]>(this.apiUrl);
  }

  create(author: Author): Observable<Author> {
    return this.http.post<Author>(this.apiUrl, author);
  }

}
