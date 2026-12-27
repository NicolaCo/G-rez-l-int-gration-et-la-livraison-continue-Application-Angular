
import { Component, input, InputSignal, ChangeDetectionStrategy } from '@angular/core';
import { Olympic } from '../../core/models/Olympic';

@Component({
  selector: 'app-home',
  imports: [],
  templateUrl: './home.component.html',
  changeDetection: ChangeDetectionStrategy.Eager,
  styleUrls: ['./home.component.scss'],
})
export class HomeComponent {
  public readonly olympics: InputSignal<Array<Olympic>> =
    input.required<Array<Olympic>>();

  constructor() {}
}
