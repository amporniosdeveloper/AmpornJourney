
//  Amporn Journey
//
//  Created by Amporn Sonthi on 19/7/2569 BE.
//

# Navigation Map — Amporn Journey

Source: docs/design/00-full-board.png

## Auth (ไม่มี Tab Bar)
Login / SignUp → success → MainTab (default: Trips List)

## MainTab (Bottom Tab Bar — 4 tabs)
| Tab | Icon (UI) | Screen |
|-----|-----------|--------|
| 1 Trips | suitcase | List ↔ Map (segment) |
| 2 Diary | notebook | Diary Timeline |
| 3 Profile | person | Profile |
| 4 Setting | gear | Settings |

## From Trips
- FAB "+" → New Trip Wizard (4 steps) → save → back to Trips
- Tap trip card → Trip Detail → Edit / Delete
- Segment List | Map → toggle same tab, ไม่เปลี่ยนแท็บ

## From Diary
- Tap entry/card → Trip Detail (หรือ diary detail ตามที่ implement)

## From Profile
- Edit → Edit Profile → save → back Profile

## From Setting
- Theme → Theme picker sheet/modal
