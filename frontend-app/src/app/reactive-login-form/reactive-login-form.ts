import { Component } from '@angular/core';
import { FormArray, FormControl, FormGroup, ReactiveFormsModule, Validators } from '@angular/forms';
import { passwordValidator } from './../validators/password-validator';

@Component({
  imports: [ReactiveFormsModule,],
  selector: 'app-reactive-login-form',
  styleUrl: './reactive-login-form.css',
  templateUrl: './reactive-login-form.html',
})
export class ReactiveLoginForm {
  loginForm = new FormGroup({
    username: new FormControl("", [
      Validators.maxLength(25),
      Validators.required,
      Validators.email]),

    password: new FormControl("", [
      Validators.required,
      passwordValidator
    ])
  });

  profileForm = new FormGroup({
    name: new FormControl("", [
      Validators.required,
      Validators.minLength(3),
      Validators.maxLength(10)]),
    email: new FormControl("", [
      Validators.required,
      Validators.email]),
    age: new FormControl("", [
      Validators.required,
      Validators.min(18)]),
    skills: new FormArray([
      new FormControl("", [Validators.required])
    ], [Validators.minLength(2)])
  })

  getSkills() {
    return this.profileForm.controls.skills.value
  }

  addSkill() {
    this.profileForm.controls.skills.push(
      new FormControl("", Validators.required)
    )
  }

  removeSkill(index: number) {
    this.profileForm.controls.skills.removeAt(index)
  }

  handleProfileSubmit() {
    console.log(this.profileForm.value);
  }

  handleLogin() {
    if (this.loginForm.valid) {
      console.log(this.loginForm.value);
    }
  }
}
