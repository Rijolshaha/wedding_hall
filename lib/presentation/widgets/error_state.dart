import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Premium error state widget with retry functionality
class ErrorState extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final IconData icon;

  const ErrorState({
    super.key,
    this.title = 'Xatolik yuz berdi',
    this.subtitle,
    this.errorMessage,
    this.onRetry,
    this.icon = Icons.error_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIcon(),
            const SizedBox(height: 24),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (errorMessage != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  errorMessage!,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                    fontFamily: 'monospace',
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Qayta urinish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 50,
        color: AppColors.error,
      ),
    );
  }
}

/// Network error state with specific messaging
class NetworkErrorState extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorState({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return ErrorState(
      title: 'Internetga ulanish yo\'q',
      subtitle: 'Internet aloqasini tekshiring va qayta urinib ko\'ring',
      icon: Icons.wifi_off,
      onRetry: onRetry,
    );
  }
}

/// Server error state
class ServerErrorState extends StatelessWidget {
  final int? statusCode;
  final VoidCallback? onRetry;

  const ServerErrorState({
    super.key,
    this.statusCode,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    String subtitle;
    switch (statusCode) {
      case 500:
        subtitle = 'Serverda xatolik yuz berdi. Iltimos, keyinroq urinib ko\'ring';
        break;
      case 503:
        subtitle = 'Servis vaqtincha mavjud emas';
        break;
      case 504:
        subtitle = 'Server javob bermayapti';
        break;
      default:
        subtitle = 'Serverda xatolik yuz berdi';
    }

    return ErrorState(
      title: 'Server xatosi',
      subtitle: subtitle,
      icon: Icons.cloud_off,
      onRetry: onRetry,
    );
  }
}

/// Authentication error state
class AuthErrorState extends StatelessWidget {
  final VoidCallback? onLogin;

  const AuthErrorState({
    super.key,
    this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return ErrorState(
      title: 'Avtorizatsiya xatosi',
      subtitle: 'Davom etish uchun tizimga kiring',
      icon: Icons.lock_outline,
      onRetry: onLogin,
    );
  }
}

/// Loading error with retry
class LoadingErrorState extends StatefulWidget {
  final Future<void> Function() onRetry;
  final Widget? child;

  const LoadingErrorState({
    super.key,
    required this.onRetry,
    this.child,
  });

  @override
  State<LoadingErrorState> createState() => _LoadingErrorStateState();
}

class _LoadingErrorStateState extends State<LoadingErrorState> {
  bool _isRetrying = false;

  Future<void> _handleRetry() async {
    setState(() => _isRetrying = true);
    try {
      await widget.onRetry();
    } finally {
      if (mounted) {
        setState(() => _isRetrying = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isRetrying) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: AppColors.primary,
            ),
            SizedBox(height: 16),
            Text(
              'Qayta yuklanmoqda...',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return ErrorState(
      onRetry: _handleRetry,
    );
  }
}

/// Inline error banner
class ErrorBanner extends StatelessWidget {
  final String message;
  final VoidCallback? onDismiss;
  final VoidCallback? onRetry;

  const ErrorBanner({
    super.key,
    required this.message,
    this.onDismiss,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.error.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: AppColors.error,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: AppColors.error,
                fontSize: 14,
              ),
            ),
          ),
          if (onRetry != null)
            IconButton(
              icon: const Icon(Icons.refresh, size: 20),
              color: AppColors.error,
              onPressed: onRetry,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          if (onDismiss != null) ...[
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.close, size: 20),
              color: AppColors.error,
              onPressed: onDismiss,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ],
      ),
    );
  }
}
