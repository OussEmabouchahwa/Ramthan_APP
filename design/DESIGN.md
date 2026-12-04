# Sakina — Design system « Kairouan »

Inspiré du Coran bleu de Kairouan : fond indigo, encre d'or, titres en kufi. Deux thèmes : sombre « indigo » et clair « papier ». L'app suit le réglage du téléphone, avec un choix manuel dans Profil (Système / Clair / Sombre). Material 3 pour la structure, la navigation et les composants ; la marque passe par les couleurs, la typo et un seul geste signature.

## Couleurs (Material color roles)

| Token | Hex | Rôle Material | Usage |
|---|---|---|---|
| ground | #10163F | surface / background | Fond de tous les écrans |
| s1 | #161E52 | surfaceContainerLow | Groupes de listes, cadran de la boussole |
| s2 | #1B2560 | surfaceContainer | Navigation bar, barre de lecture, bouton compteur |
| s3 | #24306F | surfaceContainerHigh | Ligne active (prochaine prière), icônes de liste |
| line | #2C3A7E | outlineVariant | Séparateurs, rails, points vides |
| ink | #F2EBD9 | onSurface | Texte principal |
| ink2 | #AEB5D8 | onSurfaceVariant | Texte secondaire, icônes inactives |
| ink3 | #7F88B8 | outline | Texte tertiaire, bordures de champs |
| gold | #D6AE55 | primary | Compte à rebours, points remplis, bouton principal, icône active |
| gold2 | #EACF8E | primaryFixedDim | Versets du Coran, texte sur fond doré clair |
| gold 16 % | rgba(214,174,85,.16) | primaryContainer | Indicateur actif de la nav bar, chip sélectionnée |
| on-gold | #121A47 | onPrimary | Texte sur bouton doré |
| alert | #E8806A | error | Erreurs uniquement |

### Thème clair

| Token | Clair | Note |
|---|---|---|
| ground | #F5F6FA | Fond |
| s1 | #FFFFFF | Groupes, cadran |
| s2 | #ECEEF6 | Nav bar, barre de lecture |
| s3 | #E3E7F6 | Ligne active |
| line | #D3D8EA | Séparateurs, points vides |
| ink | #141B4D | Texte principal (indigo) |
| ink2 | #4C557F | Texte secondaire |
| ink3 | #69719A | Texte tertiaire |
| gold | #B38A2A | Points et formes dorés uniquement (pas de texte) |
| gold2 | #86651A | Tout texte ou icône dorés : compte à rebours, liens, versets |
| gold 15 % | rgba(179,138,42,.15) | Indicateur actif, chip sélectionnée |
| primary button | #1E2A78, texte blanc | En clair, le bouton principal passe en indigo (l'or n'a pas assez de contraste) |
| alert | #B9472F | Erreurs |

Règle : l'or est la seule couleur d'accent. Pas de vert, pas de dégradé, pas de halo.

## Typographie (sp)

| Rôle | Police | Taille / interligne | Usage |
|---|---|---|---|
| Display | Reem Kufi 500 | 68 / 72 | Compte à rebours |
| Display S | Reem Kufi 500 | 56–76 | Degré qibla, chiffre du compteur |
| Headline | Reem Kufi 500 | 24–34 | Titres d'écran, nom de la prière, titre de chapitre |
| Wordmark | Reem Kufi 600 | 28 (app bar) / 64 (login) | « سكينة » en or |
| Title | Readex Pro 500 | 16–17 | Titres de listes, horaires de la liste |
| Body | Readex Pro 400 | 14–16 | Texte d'interface |
| Label | Readex Pro 500 | 12–13 | Nav bar, chips, métadonnées |
| Sacred L | Amiri 400 | 46 / 74 | Dhikr en cours |
| Sacred | Amiri 400 | 21 / 38 (récit), 26 / 48 (verset, en or) | Hadith, récits, versets |

Heures en chiffres occidentaux (12:15), chiffres tabulaires.

## Espacements et formes

- Grille de 4 dp. Marges écran 24 dp (groupes : 16 dp).
- Rayons : champs 8, chips 10, icônes de liste 14, lignes actives 18, groupes 24, barre de lecture 28 (haut), boutons pilule 26.
- Cibles tactiles ≥ 48 dp. Navigation bar 80 dp + barre de gestes.
- Une seule ombre : bouton du compteur (0 10 30 rgba(4,6,24,.45)).

## Geste signature : les points d'or

Les points de vocalisation dorés du manuscrit, utilisés comme seul langage de progression :
- **Accueil** : bande des 5 prières sur un filet ; passé = point plein, prochaine = double anneau, à venir = anneau vide. Le filet doré avance de droite à gauche (RTL) jusqu'à maintenant.
- **Prière** : même logique en colonne verticale à droite de la liste.
- **Dhikr** : anneau de N points (ex. 33) autour du bouton ; un point se remplit à chaque tap, le prochain est cerclé.
- **Lecture / reprise** : ligne de points pour la progression du récit et la séquence de adhkar.
- **Qibla** : cadran de points (tous les 5°, plus gros tous les 30°).

## Composants (Material 3)

Top app bar small, NavigationBar 5 destinations (الرئيسية، الصلاة، الأذكار، القصص، حسابي), ListTile dans des groupes arrondis, FilterChip / AssistChip, OutlinedTextField, FilledButton (or), OutlinedButton, TextButton, FilledTonalButton. Icônes : Material Symbols Rounded ; icône « الأذكار » = chapelet (SVG fourni dans les maquettes).

## Interdits

Cartes identiques icône + titre, dégradés, halos, silhouettes de mosquée décoratives, texte gris neutre sur indigo (toujours ink2/ink3 teintés), plus d'une couleur d'accent.
