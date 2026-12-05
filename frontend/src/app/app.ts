import { Component } from '@angular/core';
import { RouterLink, RouterOutlet } from '@angular/router';

@Component({
  selector: 'din-root',
  imports: [RouterOutlet, RouterLink],
  template: `
    <header class="topbar">
      <a routerLink="/" class="brand">DiN Trade</a>
    </header>
    <main class="content">
      <router-outlet />
    </main>
  `,
  styles: `
    .topbar { display: flex; align-items: center; height: 56px; padding: 0 24px; background: var(--din-primary); }
    .brand { color: #fff; font-weight: 700; font-size: 1.2rem; text-decoration: none; }
    .content { padding: 24px; max-width: 1200px; margin: 0 auto; }
  `,
})
export class App {}
