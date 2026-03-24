# Farg'ona Wedding App - Clean Architecture & Models Documentation

## 📁 Folder Structure (Clean Architecture)

```
lib/
├── core/                          # Umumiy core componentlar
│   ├── constants/                 # AppConstants, AppColors, AppTheme
│   │   ├── app_colors.dart        # Ranglar palitrasi
│   │   ├── app_constants.dart     # API endpoint va timeout sozlamalari
│   │   └── app_theme.dart         # Light va Dark tema
│   ├── errors/                    # Xatolarni handle qilish
│   │   ├── exceptions.dart        # Custom exceptionlar
│   │   └── failures.dart          # Failure classlari (Equatable)
│   ├── network/                   # Dio konfiguratsiyasi
│   │   └── dio_client.dart        # HTTP client setup
│   └── utils/                     # Helper utilities
│       └── helpers.dart           # Format, validation va boshqa util funksiyalar
│
├── data/                          # Data layer
│   ├── models/                    # Barcha API modellar (fromJson/toJson)
│   │   ├── models.dart            # Export file
│   │   ├── auth_models.dart       # Login, Register modellari
│   │   ├── booking_model.dart     # Bronlash ma'lumotlari
│   │   ├── category_model.dart    # To'yxona kategoriyalari
│   │   ├── comment_model.dart     # Izohlar
│   │   ├── favorite_model.dart    # Sevimlilar
│   │   ├── hall_model.dart        # To'yxona asosiy model
│   │   ├── hall_photo_model.dart  # To'yxona rasmlari
│   │   ├── notification_model.dart # Xabarlar
│   │   ├── paginated_response.dart # Sahifalash uchun generic model
│   │   ├── profile_model.dart     # Foydalanuvchi profili
│   │   ├── rating_model.dart      # Reytinglar
│   │   ├── service_model.dart    # Xizmatlar
│   │   ├── token_response.dart    # JWT token javobi
│   │   └── user_model.dart        # Foydalanuvchi asosiy model
│   └── repositories/              # Repository implementatsiyalari
│
├── domain/                        # Domain layer (business logic)
│   ├── entities/                  # Core business entities
│   │   ├── entities.dart
│   │   ├── booking_entity.dart
│   │   ├── hall_entity.dart
│   │   └── user_entity.dart
│   ├── repositories/              # Repository interfeyslari
│   │   ├── auth_repository.dart
│   │   ├── booking_repository.dart
│   │   ├── hall_repository.dart
│   │   └── repositories.dart
│   └── usecases/                  # Use cases
│       ├── auth_usecases.dart
│       ├── booking_usecases.dart
│       ├── hall_usecases.dart
│       └── usecases.dart
│
├── presentation/                  # Presentation layer
│   ├── blocs/                     # BLoC pattern
│   │   ├── auth/
│   │   │   └── auth_bloc.dart
│   │   ├── favorites/
│   │   │   └── favorites_bloc.dart
│   │   ├── halls/
│   │   │   ├── halls_bloc.dart
│   │   │   └── hall_detail_bloc.dart
│   │   ├── bookings/
│   │   │   └── booking_bloc.dart
│   │   ├── notifications/
│   │   │   └── notifications_bloc.dart
│   │   └── blocs.dart
│   └── widgets/                   # Reusable widgets
│
└── main.dart
```

---

## 📋 Model Hujjatlari

### 1. UserModel (`lib/data/models/user_model.dart`)

**Maqsad:** Foydalanuvchi asosiy ma'lumotlarini saqlash

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Unikal identifikator |
| `username` | `String` | Foydalanuvchi nomi |
| `email` | `String?` | Email manzili |
| `firstName` | `String?` | Ism |
| `lastName` | `String?` | Familiya |
| `role` | `String` | Rol: user, owner, admin |
| `dateJoined` | `DateTime?` | Ro'yxatdan o'tgan sana |

**Metodlar:** `fromJson()`, `toJson()`, `copyWith()`, `Equatable`

---

### 2. ProfileModel (`lib/data/models/profile_model.dart`)

**Maqsad:** Foydalanuvchi profiling kengaytirilgan ma'lumotlari

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Profil identifikatori |
| `username` | `String` | Foydalanuvchi nomi |
| `email` | `String?` | Email manzili |
| `fullName` | `String?` | To'liq ism |
| `phone` | `String?` | Telefon raqam |
| `avatar` | `String?` | Profil rasmi URL |
| `address` | `String?` | Manzil |
| `bio` | `String?` | Biografiya |
| `createdAt` | `DateTime?` | Yaratilgan vaqt |
| `updatedAt` | `DateTime?` | Yangilangan vaqt |

---

### 3. HallModel (`lib/data/models/hall_model.dart`)

**Maqsad:** To'yxona ma'lumotlarini saqlash va ko'rsatish

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | To'yxona identifikatori |
| `name` | `String` | To'yxona nomi |
| `description` | `String?` | Tavsif |
| `category` | `CategoryModel?` | Kategoriya |
| `capacity` | `int?` | Maksimal mehmonlar soni |
| `pricePerSeat` | `double?` | Har bir o'rindiq narxi |
| `address` | `String?` | Manzil |
| `phone` | `String?` | Telefon |
| `latitude` | `double?` | GPS kenglik |
| `longitude` | `double?` | GPS uzunlik |
| `status` | `HallStatus` | Status: active, inactive, pending |
| `avgRating` | `double?` | O'rtacha reyting |
| `totalRatings` | `int?` | Jami reytinglar soni |
| `photos` | `List<HallPhotoModel>?` | Rasmlar ro'yxati |
| `services` | `List<ServiceModel>?` | Xizmatlar ro'yxati |
| `owner` | `UserModel?` | Ega ma'lumotlari |
| `createdAt` | `DateTime?` | Yaratilgan vaqt |

**Enum:** `HallStatus { active, inactive, pending }`

---

### 4. CategoryModel (`lib/data/models/category_model.dart`)

**Maqsad:** To'yxona kategoriyalarini guruhlash

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Kategoriya identifikatori |
| `name` | `String` | Kategoriya nomi |
| `icon` | `String?` | Icon nomi |

---

### 5. HallPhotoModel (`lib/data/models/hall_photo_model.dart`)

**Maqsad:** To'yxona rasmlari

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Rasm identifikatori |
| `image` | `String` | Rasm URL |
| `isMain` | `bool` | Asosiy rasm belgisi |
| `caption` | `String?` | Rasm sarlavhasi |
| `uploadedAt` | `DateTime?` | Yuklangan vaqt |

---

### 6. ServiceModel (`lib/data/models/service_model.dart`)

**Maqsad:** To'yxona qo'shimcha xizmatlari

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Xizmat identifikatori |
| `name` | `String` | Xizmat nomi |
| `description` | `String?` | Tavsif |
| `price` | `double?` | Narx |
| `isIncluded` | `bool` | Asosiy narxga kiritilganmi |

---

### 7. BookingModel (`lib/data/models/booking_model.dart`)

**Maqsad:** Bronlash ma'lumotlarini saqlash

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Bron identifikatori |
| `user` | `int?` | Foydalanuvchi ID |
| `userName` | `String?` | Foydalanuvchi nomi |
| `hall` | `int?` | To'yxona ID |
| `hallName` | `String?` | To'yxona nomi |
| `eventDate` | `DateTime?` | Tadbir sanasi |
| `guestCount` | `int?` | Mehmonlar soni |
| `totalPrice` | `double?` | Jami narx |
| `status` | `BookingStatus` | Status |
| `notes` | `String?` | Izohlar |
| `createdAt` | `DateTime?` | Yaratilgan vaqt |

**Enum:** `BookingStatus { pending, confirmed, cancelled }`

---

### 8. NotificationModel (`lib/data/models/notification_model.dart`)

**Maqsad:** Ilova ichidagi bildirishnomalar

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Xabar identifikatori |
| `title` | `String?` | Sarlavha |
| `message` | `String?` | Xabar matni |
| `isRead` | `bool` | O'qilganligi |
| `createdAt` | `DateTime?` | Yaratilgan vaqt |

---

### 9. RatingModel (`lib/data/models/rating_model.dart`)

**Maqsad:** To'yxonaga baho berish

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Baho identifikatori |
| `user` | `int?` | Foydalanuvchi ID |
| `userName` | `String?` | Foydalanuvchi nomi |
| `hall` | `int?` | To'yxona ID |
| `score` | `int` | Baho (1-5) |
| `createdAt` | `DateTime?` | Yaratilgan vaqt |

---

### 10. CommentModel (`lib/data/models/comment_model.dart`)

**Maqsad:** To'yxona haqida izohlar

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Izoh identifikatori |
| `user` | `int?` | Foydalanuvchi ID |
| `userName` | `String?` | Foydalanuvchi nomi |
| `hall` | `int?` | To'yxona ID |
| `parent` | `int?` | Javob uchun ota izoh ID |
| `text` | `String?` | Izoh matni |
| `isApproved` | `bool` | Tasdiqlanganligi |
| `createdAt` | `DateTime?` | Yaratilgan vaqt |

---

### 11. FavoriteModel (`lib/data/models/favorite_model.dart`)

**Maqsad:** Foydalanuvchi sevimli to'yxonalari

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `id` | `int` | Sevimli identifikatori |
| `user` | `int?` | Foydalanuvchi ID |
| `hall` | `int?` | To'yxona ID |
| `hallName` | `String?` | To'yxona nomi |
| `createdAt` | `DateTime?` | Qo'shilgan vaqt |

---

### 12. TokenResponse (`lib/data/models/token_response.dart`)

**Maqsad:** JWT autentifikatsiya tokenlari

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `access` | `String?` | Access token |
| `refresh` | `String?` | Refresh token |
| `username` | `String?` | Foydalanuvchi nomi |
| `password` | `String?` | Parol (faqat so'rovda) |

---

### 13. PaginatedResponse<T> (`lib/data/models/paginated_response.dart`)

**Maqsad:** API sahifalash javoblarini generic tarzda qayta ishlash

**Maydonlar:**
| Maydon | Turi | Tavsif |
|--------|------|--------|
| `count` | `int` | Jami elementlar soni |
| `next` | `String?` | Keyingi sahifa URL |
| `previous` | `String?` | Oldingi sahifa URL |
| `results` | `List<T>` | Elementlar ro'yxati |

**Metodlar:**
- `hasNextPage` - Keyingi sahifa bormi
- `hasPreviousPage` - Oldingi sahifa bormi
- `isPaginated` - Sahifalanganmi

---

## ✅ Model Xususiyatlari

Barcha modellar quyidagi xususiyatlarga ega:

1. **`fromJson()`** - JSON dan model yaratish
2. **`toJson()`** - Modelni JSON ga aylantirish
3. **`copyWith()`** - Maydonlarni yangilab, yangi model yaratish
4. **`Equatable`** - Modelni taqqoslash imkoniyati
5. **Helper metodlar** - Har bir model uchun maxsus metodlar (masalan: `formattedPrice`, `isPending`, `ratingDisplay`)

---

## 🎯 Foydalanish Misollari

```dart
// HallModel yaratish
final hall = HallModel.fromJson({
  'id': 1,
  'name': 'Grand Palace',
  'capacity': 500,
  'price_per_seat': '150000',
});

// Booking yaratish
final booking = BookingModel(
  id: 1,
  hall: 1,
  hallName: 'Grand Palace',
  eventDate: DateTime(2025, 6, 15),
  guestCount: 200,
  status: BookingStatus.pending,
);

// copyWith misol
final updatedBooking = booking.copyWith(
  status: BookingStatus.confirmed,
  totalPrice: 30000000.0,
);

// PaginatedResponse misol
final response = PaginatedResponse<BookingModel>.fromJson(
  json,
  (json) => BookingModel.fromJson(json),
);
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  dio: ^5.3.3
  intl: ^0.18.1
```

---

Bu hujjatlar Farg'ona Wedding ilovasi uchun Clean Architecture va Data Models ni to'liq qamrab oladi.
