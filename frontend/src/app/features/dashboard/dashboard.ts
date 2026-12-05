import { Component } from '@angular/core';

@Component({
  selector: 'din-dashboard',
  template: `
    <h1>Tableau de bord</h1>
    <p>Bienvenue sur DiN Trade. Les modules du lot 1 seront ajoutés ici :</p>
    <ul>
      @for (module of modules; track module) {
        <li>{{ module }}</li>
      }
    </ul>
  `,
})
export class Dashboard {
  protected readonly modules = [
    'Catalogue et nomenclatures',
    'Simulation des droits ZLECAf',
    "Vérification de l'origine",
    'Commandes et proformas',
    'Documents et certificat d\'origine',
    'Paiements',
  ];
}
