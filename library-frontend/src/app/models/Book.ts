import { Author } from './Author';

export interface Book {
  id?: number;
  title: string;
  year: number;
  author_id: number;
  author?: Author;
}
