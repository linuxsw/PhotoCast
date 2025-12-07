
# 제품 요구사항 문서(PRD) — SkyLens (스카이렌즈)

> *버전:* 2025-11-16  
> *언어:* 한국어 (i18n 기반 다국어 확장)  
> *대상 플랫폼:* iOS / Android (폰 & 태블릿 반응형 UI)

---

## 1) 제품 개요

**목표:** 사진가가 일출/일몰의 “좋은 하늘” 순간을 예측·계획하고, 현장 동선(트레일)과 촬영 노하우를 기록·공유하도록 돕는 모바일 앱.  
**핵심 가치:** 현장성(오프라인 캐시), 예측 정확도(Beautiful Sky %), 기록의 구조화(Trips/Trails), 공유성(KML/KMZ·SNS).

---

## 2) 주요 사용자 & 페르소나

- 아마추어/프로 사진가, 여행/풍경/자연 사진가
- 장비 중심 크리에이터(렌즈·RAW 촬영) 및 SNS 공유 지향 사용자
- 하이킹·원거리 이동을 포함한 촬영 계획 사용자

---

## 3) 정보 구조(탭 구조)

```
[ Guide | Map | Locations | Trips | Trails | Settings ]
```
- **Guide:** 오늘/내일 요약, Golden/Blue hour, 공지/Tip
- **Map:** 내 위치/저장 위치/트레일·뷰포인트 지도
- **Locations:** 위치 목록(‘…’ 메뉴: Add Trip, View on Map, Configure Alerts, Delete)
- **Trips:** 촬영 로그(여행/출사 기록) 탭. 우상단 ‘+’로 Add Trip
- **Trails:** 촬영 지점에 도달하기 위한 경로/포인트 묶음. 우상단 ‘+’로 Add Trail
- **Settings:** 계정, 언어(KO/EN), 알림, 단위, 구독(Plus/Premium)

---

## 4) 핵심 기능(MVP)

### 4.1 위치 기반 예보(Location-Aware Forecasts)
- 현재 위치 자동감지 + 수동 검색/저장
- 기상 데이터: 구름량, 가시거리, 안개/헤이즈 확률, 기온/습도
- 천문 데이터: 일출/일몰, Golden/Blue hour
- 온라인 시 API 실시간, 오프라인 시 마지막 캐시 사용

### 4.2 **Beautiful Sky % (0–100, 그레이드 스코어)**
- **온디바이스** 점수 계산: 최신 온라인 예보 또는 마지막 캐시 데이터 기반
- 기본 가중치 + 사용자 가중치 커스터마이즈(초기값 복원 가능)
- **알림 트리거 임계값**(예: 70%) 초과 시 푸시 알림
- (간단 공식, 상세는 §9)
  - 입력: 구름량, 구름고도/태양고도, 가시거리/헤이즈, 안개확률, 지형고도 대비, 계절/월
  - 출력: 0–100%

### 4.3 사진 업로드 & 메타데이터
- 갤러리 선택 + **인앱 카메라 촬영**
- EXIF 자동 파싱(가능 시) → 저널 필드 자동 채움, 이후 수동 수정 가능
- 포맷: **HEIC/JPEG/RAW(DNG)** 등(디바이스 지원 범위)
- 공개/비공개, 태그/자동 태깅(옵션)

### 4.4 알림 & 구독
- 위치/조건 기반 알림(Beautiful Sky % 임계값, 일출/일몰 리마인더)
- iOS/Android 시스템 알림 사용

### 4.5 저널 & 북마크
- 촬영 세션/노트/장비/설정 기록
- **Apple/Google Calendar 연동**(계획/히스토리 기록)

### 4.6 **Trips (새 탭)**
- 목적: 사용자가 저장한 **Location**을 기반으로 출사 기록(Log) 생성
- 진입: (1) **Trips 탭** 우상단 **‘+’**, (2) **Locations ‘…’** → **Add Trip**(상단 고정)
- **Add Trip 화면**
  - 타이틀: *Add Trip* (여행 차량/비행 배경 이미지)
  - 필수: Location 선택(저장된 목록에서), 날짜/시간(현재값 기본, 수정 가능)
  - 선택: 사진(갤러리/카메라), Trail 선택(해당 Location의 Trails)
  - 저장 후: 사진/트레일 없이도 Trip 생성 가능
  - 공유: Facebook, Instagram, X

### 4.7 **Trails (새 탭)**
- 목적: **한 Location에 다수 트레일** 관리(촬영 포인트로 가는 경로)
- **Add Trail 화면**
  - Location 선택, Trail 이름/난이도/설명
  - **GPS 경로**(수동/자동 입력), 구글 지도/어스 링크
  - 촬영 팁, 최적 시간대/계절, 장비/허가 정보, 네트워크/가이드/리소스
  - **중간 지점(Intermediate Points)**: 각 지점에 **좌표·사진·설명** 첨부
  - 저장/공유: **KML/KMZ**(지오태그/사진 첨부)로 내보내기, 공개/비공개
- Trips에서 선택 연결 가능(선택사항)

---

## 5) 고급 기능(Plus/Premium)

- 멀티 로케이션 동시 예보 비교
- “이번 주 추천 3곳” AI 제안
- Lightroom/Google Photos/iCloud 연동
- 라이브 스카이캠/웹캠 오버레이(가능 시)
- 커뮤니티 투표/랭킹
- **공유 Trails/Trips 디스커버**(공개 항목 탐색)

> **과금 모델:** Free(핵심) + **Plus/Premium 구독(IAP: Apple/Google)**  
> 예: 광고 제거, 멀티 위치, 고급 분석, 확장 저장/백업, 공유 검색

---

## 6) 기술 의존성

- 날씨: Tomorrow.io / OpenWeatherMap / WeatherAPI (중 하나 이상)
- 천문: sunrise-sunset.org(또는 동등 API)
- 맵/지오: Google Maps/Geocoding, KML/KMZ Export
- 백엔드: Firebase/Firestore 또는 Supabase
- 앱 프레임워크: Flutter 또는 React Native(네이티브 모듈로 카메라/파일/지도)
- i18n: KO/EN, 런타임 전환 & 리소스 번들(확장 가능)
- 디바이스: 폰/태블릿 반응형 레이아웃

---

## 7) 데이터 모델(요약)

### 7.1 Users
- `id`, `email`, `displayName`, `tier(Free|Plus|Premium)`, `prefs(i18n, unit, thresholds)`, `savedLocationIds[]`

### 7.2 Locations
- `id`, `name`(Google Maps 기반), `lat`, `lng`, `timezone`, `elevation`
- **trailNotes (per-user, 비공유 기본):**
  - `description`, `trailDirection`, `googleDirectionsUrl`, `difficulty`
  - `gps`(center), `googleMapsUrl`, `googleEarthUrl`
  - `tips`, `drivingDirections`, `bestTimeOfDay`, `bestTimeOfYear`
  - `recommendedLens`, `lensSettings`, `permitText`
  - `shotDirection`, `equipmentChecklist[]`
  - `expectedPhotographers`, `networkService`, `areaGuides`, `externalResources[]`

### 7.3 Forecasts
- `id`, `locationId`, `datetime`, `cloudCover`, `visibility`, `fogProb`, `hazeIndex`, `sunAlt`, `sunAz`, `beautyScore`

### 7.4 Photos
- `id`, `userId`, `locationId?`, `tripId?`
- `timestamp`, `uri`, `caption`, `tags[]`, `privacy`
- `exif{iso, shutter, aperture, focal, camera, lens, …}` (가능 시)
- 원본/썸네일 경로, 로컬 캐시 키

### 7.5 **Trails**
- `id`, `userId`, `locationId`, `name`, `description`, `difficulty`
- `route`(LineString, 좌표 리스트), `googleMapsUrl`, `googleEarthUrl`
- `tips`, `bestSeason`, `bestTimeOfDay`, `permitText`, `gearChecklist[]`
- `network`, `resources[]`, `isShared`, `kmlExportUri?`
- **points[] (IntermediatePoints):** `{ id, order, lat, lng, photos[], note }`

### 7.6 **Trips**
- `id`, `userId`, `locationId`, `title`, `datetime`
- `photoIds[]`, `trailId?`, `shareTargets[]`, `notes?`

> 실제 스키마 설계 시: 인덱스(지역·시간), 사진 스토리지 분리, 소유권/공개 범위 필드 엄격화 필요.

---

## 8) 알GORITHM 사양 — Beautiful Sky % (개요)

### 8.1 입력 정규화
- `C = clamp(1 - |cloudCover - 0.55| / 0.55, 0, 1)`  (이상적 구름량 40–70%)
- `V = normalize(visibility)` , `H = 1 - normalize(haze)` , `F = 1 - fogProb`
- `S = sunAngleFactor(sunAlt, sunAz, timeOfDay)`
- `T = seasonFactor(month)` , `E = terrainFactor(terrainElev, cloudBase)`

### 8.2 가중 합 & 스케일링
```
score_raw = wC*C + wV*V + wH*H + wF*F + wS*S + wT*T + wE*E
score = round(100 * clamp(score_raw, 0, 1))
```
- 기본 가중치 예: wC=0.25, wS=0.2, wV=0.15, wH=0.15, wF=0.1, wE=0.1, wT=0.05
- 사용자 가중치 커스터마이즈 가능(설정에 저장).

### 8.3 알림
- `score >= threshold`(기본 70) 시 푸시 알림
- 스팸 방지: 동일 위치/시간대 최소 간격, 상승 교차만 트리거

### 8.4 오프라인/온디바이스
- 캐시된 최신 예보로 계산, 온라인 시 자동 갱신

---

## 9) 오프라인·동기화·캐시

- **캐시:** 위치/예보/트레일/트립/썸네일 로컬 저장
- **동기화 충돌:** 최종 수정 시각 우선 + 필드 단위 머지(메모/노트)
- **백업/복구:** 클라우드 스토리지(사용자 계정 귀속), 사진 원본은 선택적 업로드
- API **레이트 리미트** 대비 백오프/스케줄링

---

## 10) 보안·개인정보·권한

- 로그인(OAuth/Apple/Google) + 최소 정보 수집
- 사진/파일/위치/알림 권한 온디맨드 요청
- 공개 범위: 비공개/친구공개/전체공개(차등 도입 가능)
- 신고/차단(커뮤니티 도입 시), 부적절 콘텐츠 모더레이션 파이프라인
- 데이터 암호화(전송 암호화, 민감 필드 서버측 암호화 권장)

---

## 11) 성능·품질·접근성

- 앱 기동 < 2.5s, 메인 스크롤 60fps 목표
- 저사양 디바이스에서 예측 계산 150ms 내
- 접근성: 동적 폰트, 스크린리더 라벨, 명암비
- 에러 상태 UX: API 실패 시 캐시·재시도 안내, 오프라인 배지

---

## 12) 국제화(i18n)

- 한국어/영어 동시 지원(런타임 전환)
- 날짜·시간·단위(미터/피트, °C/°F) 로컬라이징
- 텍스트 외 지도/형식도 로캘 의존 고려

---

## 13) 가격·플랜(예시)

- **Free:** 단일 위치, 기본 예보, Trip/Trail 로컬 사용
- **Plus:** 멀티 위치, 고급 필터/알림, 확장 저장, KML 내보내기
- **Premium:** 커뮤니티 탐색, 고급 분석, 클라우드 원본 백업, 우선 지원

---

## 14) MVP 범위

- 단일 위치 예보·알림(임계값 70 고정 UI), 기본 가중치
- Trips/Trails 기본 작성·편집·보기, **KML/KMZ 내보내기**
- 사진 업로드(갤러리/카메라), EXIF 자동 파싱(가능 시)
- 오프라인 캐시·기본 동기화, KO/EN, 폰/태블릿

---

## 15) 로드맵(요약)

- **M1:** MVP 빌드/클로즈드 베타
- **M2:** 멀티 위치/고급 알림/가중치 커스터마이즈 UI
- **M3:** 커뮤니티 공개/검색, 추천 3곳, 워크숍/가이드 카탈로그
- **M4:** 외부 포토 클라우드 연동, 고급 분석

---

## 16) 성공 지표

- DAU/WAU, 리텐션(D1/D7/D30)
- 알림 옵트인/클릭률, Trip/Trail 작성 건수
- 공유(KML/SNS) 횟수, 유료 전환율/해지율

---

## 17) QA·릴리스 전략

- 유닛/통합/E2E(오프라인/권한/카메라/지도) 테스트
- 필드 테스트(저전력·약한 네트워크), 크래시 모니터링
- 점진적 롤아웃, A/B 테스트(알림 임계값, 추천 섹션)

---

## 18) 미해결/결정 필요 항목

1. 맵 SDK 최종 선택(Google 지도 + 오프라인 타일 대안 여부)
2. 사진 원본 클라우드 업로드 기본값(ON/OFF) 및 요금제 용량
3. 공개 Trails/Trips의 검색·노출 정책(신고/검증/신뢰도)
4. 정확도 향상을 위한 외부 소스(위성 구름고도/에어리졸) 추가 여부
5. iOS/Android 카메라 RAW 지원 범위 및 편집 파이프라인
