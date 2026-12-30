# InstagramProfileView — Forklaring

Her er en enkel forklaring på fire ting: hvordan profilbildet byttes ut, hvordan bildet havner i `posts`, hvordan `LazyVGrid` bygger feeden, og hva `@State` brukes til.

## 1. Hvordan profilbildet byttes ut

Dette skjer i tre steg via `PhotosPicker`:

```swift
@State private var selectedProfileItem: PhotosPickerItem?
@State private var profileImage: UIImage?
```

- **Steg 1:** Du trykker på den runde profilsirkelen, som er en `PhotosPicker`. Da åpnes bildevelgeren (bildebiblioteket på telefonen).
- **Steg 2:** Når du velger et bilde, lagres *referansen* til bildet i `selectedProfileItem` (ikke selve bildet ennå — bare en "pekepinn" til det).
- **Steg 3:** `.onChange(of: selectedProfileItem)` oppdager at valget endret seg, og starter en `Task` (asynkron oppgave) som faktisk laster ned bildedataen med `loadTransferable(type: Data.self)`, gjør den om til et `UIImage`, og lagrer det i `profileImage`.

Så snart `profileImage` får en verdi, tegner `ZStack`-en bildet oppå den grå sirkelen automatisk — fordi SwiftUI alltid tegner brukergrensesnittet på nytt når en `@State`-variabel endrer seg.

## 2. Hvordan bildet havner i `posts`

Dette går via kamera, ikke bildevelgeren:

```swift
@State private var posts: [UIImage] = []
@State private var showCamera: Bool = false
@State private var cameraImage: UIImage?
```

- Du trykker på **+**-knappen i toolbaren. Den setter `cameraImage = nil` (rydder opp gammel verdi) og `showCamera = true`, som åpner kamera-sheeten.
- Du tar et bilde. `CameraPicker` skriver det bildet inn i `cameraImage` via bindingen (`$cameraImage`).
- Når sheeten lukkes, kjører `onDismiss`-blokken automatisk:

```swift
.sheet(isPresented: $showCamera) {
    if let cameraImage {
        posts.insert(cameraImage, at: 0)
    }
}
```

Hvis `cameraImage` faktisk fikk et bilde (altså ikke `nil`), legges det inn **først** i `posts`-arrayen (`at: 0`) — så det nyeste bildet havner øverst i feeden.

## 3. Hvordan `LazyVGrid` bygger feeden

```swift
private let columns = [
    GridItem(.flexible(), spacing: 2),
    GridItem(.flexible(), spacing: 2),
    GridItem(.flexible(), spacing: 2)
]
```

Dette definerer **3 kolonner** som deler bredden likt mellom seg (`.flexible()`), med 2 punkter mellomrom.

```swift
LazyVGrid(columns: columns, spacing: 2) {
    ForEach(posts, id: \.self) { post in
        Image(uiImage: post)
            .resizable()
            .scaledToFill()
            .frame(height: 160)
            .clipped()
    }
}
```

- `LazyVGrid` går gjennom `posts`-arrayen med `ForEach`, og plasserer hvert bilde automatisk inn i rutenettet — først i kolonne 1, så 2, så 3, så starter neste rad.
- **"Lazy"** betyr at bildene bare bygges/lastes når de faktisk er synlige på skjermen (ikke alle på en gang) — bra for ytelse hvis du har mange bilder.
- `.scaledToFill()` + `.clipped()` sørger for at hvert bilde fyller sin faste rute (160 i høyden) uten å bli forvrengt, og klipper bort det som stikker utenfor.

Siden `posts` er `@State`, oppdateres hele rutenettet automatisk hver gang et nytt bilde legges til.

## 4. Hva `@State` brukes til generelt

`@State` er SwiftUIs måte å si: **"denne variabelen eies av denne viewen, og når den endrer seg, skal skjermen tegnes på nytt."**

I denne filen brukes `@State` til fem forskjellige ting:

| Variabel | Hva den holder styr på |
|---|---|
| `selectedProfileItem` | Hvilket bilde brukeren nettopp valgte i bildevelgeren |
| `profileImage` | Det ferdig-lastede profilbildet som skal vises |
| `posts` | Listen over alle bilder i feeden (rutenettet) |
| `showCamera` | Om kamera-sheeten er åpen eller lukket (`true`/`false`) |
| `cameraImage` | Bildet som nettopp ble tatt med kamera, før det legges inn i `posts` |

Uten `@State` ville ikke SwiftUI visst at noe hadde endret seg — knappetrykk, nye bilder osv. ville ikke vist seg på skjermen i det hele tatt. `@State` er i praksis "minnet" til viewen, og er grunnen til at grensesnittet oppdaterer seg live når du velger et bilde eller tar et nytt.
