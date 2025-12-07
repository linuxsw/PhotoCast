# SkyLens Wireframe v1 (KO) — Add Trip / Add Trail 중심
> 모델: GPT-5 Thinking  
> 디바이스: iPhone/Android 폰 & 태블릿 (반응형)  
> 버전: 2025-11-16

---

## 공통 UI 패턴
- 상단 AppBar: 좌측 Back/Close, 가운데 Title, 우측 액션(저장/공유/+)
- 탭바: Guide | Map | Locations | **Trips** | **Trails** | Settings
- FAB 또는 상단 우측 `+` 로 생성(Trips/Trails)

---

## 1) Trips 탭 (목록)
```
┌──────────────────────────────┐   [우측 상단: + ]
│  Trips                        │
├──────────────────────────────┤
│ [카드] Trip Title            │
│  • Location: Yosemite Tunnel View
│  • Date: 2025-10-05 06:12
│  • Photos: 12   • Trail: Mist Trail
│  [ > ]                         │
├──────────────────────────────┤
│ [카드] Trip Title            │
│  • Location: ...
│  • Date: ...
│  • Photos: ... • Trail: -
│  [ > ]                         │
└──────────────────────────────┘
```
- 카드 탭 시 Trip 상세로 이동
- 우측 상단 `+`: **Add Trip** 플로우 시작

---

## 2) Locations 목록의 '…' 메뉴(오버플로)
```
[Location 카드 오른쪽 상단 '…']
┌───────────────────────┐
│ Add Trip              │  ← 상단 고정
│ View on Map           │
│ Configure Alerts      │
│ Delete                │
└───────────────────────┘
```

---

## 3) Add Trip (화면)
Title: **Add Trip** (배경: 여행 차량/비행 이미지, 반투명 오버레이)

```
┌─────────────────────────────────────────┐
│ ←  Add Trip                     [Save] │
├─────────────────────────────────────────┤
│ [Location]  Yosemite Tunnel View  [⌄]  │
│ [Date/Time]  2025-11-16 06:20     [🗓]  │
│ [Trail]      (선택) Mist Trail    [⌄]  │
│                                            
│ Photos                                     │
│ [ Add from Gallery ]  [ Take with Camera ] │
│  • 썸네일 그리드 (선택/해제, 다중)          │
│                                             │
│ Notes (optional)                            │
│ [                                   ]      │
│                                             │
│ [Cancel]                         [Add Trip] │
└─────────────────────────────────────────┘
```
- 저장 성공 시: Trip 상세로 이동 + 공유 시트(Instagram/FB/X)

**Tablet(두열 레이아웃):** 좌측 폼, 우측 썸네일 그리드/미리보기

---

## 4) Trip 상세
```
┌─────────────────────────────────────────┐
│ ←  Trip Title                [Share ⤴] │
├─────────────────────────────────────────┤
│ Location: Yosemite Tunnel View  [Map]  │
│ Date/Time: 2025-11-16 06:20             │
│ Trail: Mist Trail (보기)                │
│ Notes: ...                              │
│ Photos (그리드/풀스크린 뷰어)             │
└─────────────────────────────────────────┘
```
- Share: Instagram/FB/X, 링크 공유

---

## 5) Trails 탭 (목록)
```
┌──────────────────────────────┐   [우측 상단: + ]
│  Trails                       │
├──────────────────────────────┤
│ [카드] Mist Trail            │
│  • Location: Yosemite        │
│  • Difficulty: Moderate      │
│  • Points: 6   • Shared: Yes │
│  [ > ]                       │
├──────────────────────────────┤
│ [카드] Four-Mile Trail ...   │
│  • ...                       │
└──────────────────────────────┘
```
- 우측 상단 `+`: **Add Trail** 진입

---

## 6) Add Trail (화면)
Title: **Add Trail**

```
┌─────────────────────────────────────────┐
│ ←  Add Trail                    [Save]  │
├─────────────────────────────────────────┤
│ [Location]  Yosemite Tunnel View  [⌄]   │
│ [Trail Name]  Mist Trail                 │
│ [Difficulty]  Easy / Moderate / Hard    │
│ [Description]                            │
│ [                                       ]│
│                                          │
│ GPS Route                                │
│ [ Import KML/KMZ ] [ Draw on Map ]       │
│ [ Google Maps Link ] [ Google Earth Link ]│
│                                          │
│ Intermediate Points                      │
│  ┌ Point #1 ───────────────────────┐     │
│  │ Lat/Lng: [      ]  [📍Pick on Map]│    │
│  │ Photos: [ + Add ] (썸네일)       │     │
│  │ Note: [                     ]    │     │
│  └──────────────────────────────────┘     │
│  (+) Add Point                            │
│                                          │
│ Tips / Best Time / Gear / Permit         │
│ [ Text fields, checklist ]               │
│                                          │
│ Share Trail: [ Private ⌄ ]               │
│ [Cancel]                         [Save]  │
└─────────────────────────────────────────┘
```
- 저장 시: KML/KMZ 자동 생성 옵션(메타/사진 경로 포함)
- 공유: Private / Shared (공개)

**Tablet(두열/삼열):** 좌 폼, 우 지도/포인트 리스트

---

## 7) Trail 상세
```
┌─────────────────────────────────────────┐
│ ←  Mist Trail                 [Share ⤴] │
├─────────────────────────────────────────┤
│ Location: Yosemite (지도 미니뷰)         │
│ Difficulty: Moderate                     │
│ Route: KML 경로 미리보기(미니맵)          │
│ Points (리스트 + 썸네일)                 │
│ Tips / Best Time / Gear / Permit        │
│ Links: Google Maps / Google Earth       │
└─────────────────────────────────────────┘
```

---

## 8) i18n 키(예시)
- trips.title, trips.add, trips.share
- trip.add.title, trip.add.location, trip.add.datetime, trip.add.photos, trip.add.trail
- trails.title, trails.add, trails.share
- trail.add.title, trail.add.location, trail.add.name, trail.add.difficulty, trail.add.points.add
- common.save, common.cancel, common.share, common.select, common.map, common.importKml

---

## 9) 상태 & 에지 케이스
- 오프라인: 갤러리/카메라 사용 OK, Trip/Trail 로컬 저장 → 온라인 시 동기화
- 권한 거부: 카메라/사진/위치 권한 안내 모달 + 재시도
- KML 내보내기 실패: 재시도/공유 비활성화 처리
- 대용량 사진 선택: 썸네일 생성 및 백그라운드 업로드 큐

---

## 10) 컴포넌트 체크리스트
- DateTimePicker(현지 타임존), LocationPicker(검색/최근/즐겨찾기)
- GalleryPicker(멀티), Camera Capture(권한/저장경로)
- TrailPointEditor(지도/포토 첨부), KML Exporter
- ShareSheet(SNS/링크), MapPreview(미니/전체), Empty State
