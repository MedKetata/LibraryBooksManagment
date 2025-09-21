import { Component , OnInit,Inject } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { MatDialogRef, MAT_DIALOG_DATA } from '@angular/material/dialog';

@Component({
  selector: 'app-author-form',
  templateUrl: './author-form.component.html',
  styleUrls: ['./author-form.component.css']
})
export class AuthorFormComponent implements OnInit {
  authorForm!: FormGroup;
  backendError: string | null = null;
  constructor(
    private fb: FormBuilder,
    private dialogRef: MatDialogRef<AuthorFormComponent>,
    @Inject(MAT_DIALOG_DATA) public data: any
  ) {}

  ngOnInit(): void {
    this.authorForm = this.fb.group({
      name: ['', Validators.required]
    });
    if (this.data?.backendError) {
      this.backendError = this.data.backendError;
    }
  }

  onSubmit() {
    if (this.authorForm.valid) {
      this.dialogRef.close(this.authorForm.value);
    }
  }

}
