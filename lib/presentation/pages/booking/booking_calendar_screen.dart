import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../blocs/booking/booking_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/hall_model.dart';
import '../../widgets/cached_image.dart';
import '../../widgets/price_tag.dart';
import 'widgets/widgets.dart';

// Custom Error State for booking
class _BookingErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  
  const _BookingErrorState({
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.error.withOpacity(0.7),
            ),
            const SizedBox(height: 16),
            Text(
              'Xatolik yuz berdi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Qayta urinish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Premium Booking Calendar Screen
class BookingCalendarScreen extends StatefulWidget {
  final int hallId;

  const BookingCalendarScreen({
    super.key,
    required this.hallId,
  });

  @override
  State<BookingCalendarScreen> createState() => _BookingCalendarScreenState();
}

class _BookingCalendarScreenState extends State<BookingCalendarScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _commentController = TextEditingController();

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  int _guestCount = 50;
  bool _agreedToTerms = false;

  @override
  void initState() {
    super.initState();
    context.read<BookingBloc>().add(LoadBookingData(widget.hallId));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
    HapticFeedback.selectionClick();
  }

  void _incrementGuests() {
    setState(() => _guestCount++);
    HapticFeedback.lightImpact();
  }

  void _decrementGuests() {
    if (_guestCount > 1) {
      setState(() => _guestCount--);
      HapticFeedback.lightImpact();
    }
  }

  void _submitBooking() {
    if (_formKey.currentState?.validate() != true) return;
    if (_selectedDay == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sana tanlang!')),
      );
      return;
    }
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shartlarga rozi bo\'ling!')),
      );
      return;
    }

    final state = context.read<BookingBloc>().state;
    if (state is BookingDataLoaded) {
      context.read<BookingBloc>().add(CreateBooking(
        hallId: widget.hallId,
        eventDate: DateFormat('yyyy-MM-dd').format(_selectedDay!),
        guestCount: _guestCount,
        phoneNumber: _phoneController.text,
        notes: _commentController.text.isEmpty ? null : _commentController.text,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingBloc, BookingState>(
      listener: (context, state) {
        if (state is BookingSuccess) {
          _showSuccessDialog(state.bookingId);
        } else if (state is BookingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is BookingLoading) {
          return Scaffold(
            appBar: AppBar(title: const Text('Bron qilish')),
            body: const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        if (state is BookingError && state.hall == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Bron qilish')),
            body: _BookingErrorState(
              message: state.message,
              onRetry: () {
                context.read<BookingBloc>().add(LoadBookingData(widget.hallId));
              },
            ),
          );
        }

        if (state is BookingDataLoaded) {
          return _buildContent(state);
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Bron qilish')),
          body: const Center(child: Text('Yuklanmoqda...')),
        );
      },
    );
  }

  Widget _buildContent(BookingDataLoaded state) {
    final hall = state.hall;
    final bookedDates = state.bookedDates;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bron qilish'),
        backgroundColor: AppColors.surface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hall summary card
            _HallSummaryCard(hall: hall),
            const SizedBox(height: 24),

            // Calendar section
            _SectionTitle(title: 'Sana tanlang', icon: Icons.calendar_today),
            const SizedBox(height: 12),
            CustomCalendar(
              focusedDay: _focusedDay,
              selectedDay: _selectedDay,
              bookedDates: bookedDates,
              onDaySelected: _onDaySelected,
              onPageChanged: (focusedDay) {
                setState(() => _focusedDay = focusedDay);
              },
            ),
            const SizedBox(height: 8),
            _CalendarLegend(),
            const SizedBox(height: 24),

            // Selected date summary
            if (_selectedDay != null)
              DateSummaryCard(
                selectedDate: _selectedDay!,
                isAvailable: !bookedDates.contains(_selectedDay),
              ),
            const SizedBox(height: 24),

            // Guest count
            _SectionTitle(title: 'Mehmonlar soni', icon: Icons.people),
            const SizedBox(height: 12),
            GuestCounter(
              count: _guestCount,
              min: 1,
              max: hall.capacity ?? 500,
              onIncrement: _incrementGuests,
              onDecrement: _decrementGuests,
            ),
            const SizedBox(height: 24),

            // Price calculator
            if (hall.pricePerSeat != null)
              PriceCalculator(
                pricePerSeat: hall.pricePerSeat!,
                guestCount: _guestCount,
              ),
            const SizedBox(height: 24),

            // Contact form
            _SectionTitle(title: 'Kontakt ma\'lumotlari', icon: Icons.contact_mail),
            const SizedBox(height: 12),
            BookingForm(
              formKey: _formKey,
              nameController: _nameController,
              phoneController: _phoneController,
              commentController: _commentController,
            ),
            const SizedBox(height: 24),

            // Terms checkbox
            _TermsCheckbox(
              agreed: _agreedToTerms,
              onChanged: (value) {
                setState(() => _agreedToTerms = value ?? false);
              },
            ),
            const SizedBox(height: 24),

            // Submit button
            BlocBuilder<BookingBloc, BookingState>(
              builder: (context, state) {
                final isLoading = state is BookingSubmitting;
                return GradientButton(
                  text: isLoading ? 'Yuklanmoqda...' : 'Bron qilish',
                  onPressed: isLoading ? null : _submitBooking,
                  isLoading: isLoading,
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog(int bookingId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _BookingSuccessDialog(
        bookingId: bookingId,
        onDone: () {
          Navigator.pop(context);
          context.go('/home');
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionTitle({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _HallSummaryCard extends StatelessWidget {
  final HallModel hall;

  const _HallSummaryCard({required this.hall});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedImage(
              imageUrl: hall.primaryPhotoUrl ?? '',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hall.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                if (hall.categoryName != null)
                  Text(
                    hall.categoryName!,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                const SizedBox(height: 4),
                PriceTag(
                  price: hall.pricePerSeat,
                  showPerSeat: true,
                  fontSize: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarLegend extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LegendItem(color: AppColors.success, label: 'Bo\'sh'),
        const SizedBox(width: 24),
        _LegendItem(color: AppColors.error, label: 'Band'),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  final bool agreed;
  final ValueChanged<bool?> onChanged;

  const _TermsCheckbox({
    required this.agreed,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: agreed,
          onChanged: onChanged,
          activeColor: AppColors.primary,
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => onChanged(!agreed),
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  children: [
                    const TextSpan(text: 'Men '),
                    TextSpan(
                      text: 'foydalanish shartlari',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const TextSpan(text: ' bilan roziman'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BookingSuccessDialog extends StatelessWidget {
  final int bookingId;
  final VoidCallback onDone;

  const _BookingSuccessDialog({
    required this.bookingId,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 50,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Bron muvaffaqiyatli!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Bron raqami: #$bookingId',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tez orada siz bilan bog\'lanamiz',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onDone,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Tushundim',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
