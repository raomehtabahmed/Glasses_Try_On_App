import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/admin/disputes/presentation/providers/dispute_providers.dart';
import 'package:eyewear_shop/data/models/dispute_model.dart';

class DisputeDetailScreen extends ConsumerStatefulWidget {
  const DisputeDetailScreen({super.key, required this.disputeId});

  final String disputeId;

  @override
  ConsumerState<DisputeDetailScreen> createState() =>
      _DisputeDetailScreenState();
}

class _DisputeDetailScreenState extends ConsumerState<DisputeDetailScreen> {
  final _messageController = TextEditingController();
  final _resolutionController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _resolutionController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disputeAsync = ref.watch(
      disputeDetailProvider(widget.disputeId),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).disputeDetails,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
      ),
      body: disputeAsync.when(
        loading: () => ListView(
          padding: const EdgeInsets.all(16),
          children: List.generate(4, (_) => const ShimmerListTile()),
        ),
        error: (e, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: 16),
              Text(AppLocalizations.of(context).genericError),
            ],
          ),
        ),
        data: (dispute) => Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOrderReference(context, dispute),
                    const SizedBox(height: 16),
                    _buildCustomerInfo(context, dispute),
                    const SizedBox(height: 16),
                    _buildReasonSection(context, dispute),
                    const SizedBox(height: 16),
                    if (dispute.attachments.isNotEmpty)
                      _buildAttachmentsSection(context, dispute),
                    if (dispute.attachments.isNotEmpty)
                      const SizedBox(height: 16),
                    _buildChatSection(context, dispute),
                    const SizedBox(height: 16),
                    _buildStatusActions(context, dispute),
                    const SizedBox(height: 16),
                    _buildResolutionSection(context, dispute),
                    const SizedBox(height: 16),
                    _buildRefundButton(context, dispute),
                  ],
                ),
              ),
            ),
            _buildMessageInput(context, dispute),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderReference(BuildContext context, DisputeModel dispute) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(Icons.receipt_outlined,
                size: 20, color: AppColors.primary),
            const SizedBox(width: 10),
            Text(
              AppLocalizations.of(context).orderDetails,
              style: AppTextStyles.titleMedium(context),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '#${dispute.orderId.substring(0, 8).toUpperCase()}',
                style: AppTextStyles.labelMedium(context).copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerInfo(BuildContext context, DisputeModel dispute) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).fullName,
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: Text(
                    dispute.customerName.isNotEmpty
                        ? dispute.customerName[0].toUpperCase()
                        : '?',
                    style: AppTextStyles.titleSmall(context).copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    dispute.customerName,
                    style: AppTextStyles.bodyLarge(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReasonSection(BuildContext context, DisputeModel dispute) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).disputeReason,
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                dispute.reason,
                style: AppTextStyles.titleSmall(context).copyWith(
                  color: AppColors.warning,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              dispute.description,
              style: AppTextStyles.bodyMedium(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentsSection(
      BuildContext context, DisputeModel dispute) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Attachments',
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: dispute.attachments.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey.shade200,
                      child: Image.network(
                        dispute.attachments[index],
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image, color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatSection(BuildContext context, DisputeModel dispute) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Messages',
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 10),
            if (dispute.messages.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Text(
                    AppLocalizations.of(context).noNotifications,
                    style: AppTextStyles.bodyMedium(context).copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ),
              )
            else
              ...dispute.messages.map(
                (msg) => _ChatBubble(message: msg),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusActions(BuildContext context, DisputeModel dispute) {
    if (dispute.status == 'resolved' || dispute.status == 'closed') {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).orderStatus,
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _updateStatus(context, dispute, 'in_progress'),
                    icon: const Icon(Icons.search, size: 16),
                    label: Text(
                      AppLocalizations.of(context).underReview,
                      style: const TextStyle(fontSize: 12),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.info,
                      side: const BorderSide(color: AppColors.info),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _resolveDispute(context, dispute),
                    icon: const Icon(Icons.check_circle_outline, size: 16),
                    label: Text(
                      AppLocalizations.of(context).resolved,
                      style: const TextStyle(fontSize: 12),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _updateStatus(context, dispute, 'rejected'),
                    icon: const Icon(Icons.cancel_outlined, size: 16),
                    label: Text(
                      AppLocalizations.of(context).rejected,
                      style: const TextStyle(fontSize: 12),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResolutionSection(BuildContext context, DisputeModel dispute) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).resolveDispute,
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _resolutionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context).resolutionNotes,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRefundButton(BuildContext context, DisputeModel dispute) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => _issueRefund(context, dispute),
        icon: const Icon(Icons.money_off, size: 18),
        label: Text(AppLocalizations.of(context).refundPayment),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.error,
          side: const BorderSide(color: AppColors.error),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput(BuildContext context, DisputeModel dispute) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                maxLines: null,
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: AppColors.primary,
              radius: 22,
              child: IconButton(
                icon: const Icon(Icons.send, size: 18, color: Colors.white),
                onPressed: _sendMessage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    final message = _messageController.text.trim();
    _messageController.clear();

    ref.read(
      addDisputeMessageProvider({
        'disputeId': widget.disputeId,
        'senderId': 'admin',
        'senderRole': 'admin',
        'message': message,
      }).future,
    ).then((_) {
      ref.invalidate(disputeDetailProvider(widget.disputeId));
    });
  }

  void _updateStatus(
      BuildContext context, DisputeModel dispute, String status) {
    final note = _resolutionController.text.trim();
    ref.read(
      updateDisputeStatusProvider({
        'disputeId': dispute.id,
        'status': status,
        if (note.isNotEmpty) 'note': note,
      }).future,
    ).then((_) {
      ref.invalidate(disputeDetailProvider(widget.disputeId));
      ref.invalidate(disputesProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).success),
          ),
        );
      }
    });
  }

  void _resolveDispute(BuildContext context, DisputeModel dispute) {
    _updateStatus(context, dispute, 'resolved');
  }

  void _issueRefund(BuildContext context, DisputeModel dispute) {
    context.push('/admin/payments');
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final DisputeMessage message;

  @override
  Widget build(BuildContext context) {
    final isAdmin = message.senderRole == 'admin';
    final createdAt = message.createdAt;
    final timeStr = createdAt != null
        ? DateFormat('MMM d, h:mm a').format(createdAt)
        : '';

    return Align(
      alignment: isAdmin ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isAdmin
              ? AppColors.primary.withOpacity(0.1)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isAdmin ? 16 : 4),
            bottomRight: Radius.circular(isAdmin ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isAdmin)
              Text(
                message.senderRole.toUpperCase(),
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            if (!isAdmin) const SizedBox(height: 2),
            Text(message.message, style: AppTextStyles.bodyMedium(context)),
            const SizedBox(height: 4),
            Text(
              timeStr,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
