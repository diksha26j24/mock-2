import 'package:flutter/material.dart';
import '../models/quiz_question.dart';
import '../models/refund_topic.dart';

/// Static offline refund awareness topics.
const List<RefundTopic> kRefundTopics = [
  RefundTopic(
    id: 'ecom_return',
    title: 'Online Shopping Return Windows',
    category: 'E-Commerce',
    icon: Icons.shopping_bag_outlined,
    summary:
        'Understand standard return windows, "no-questions-asked" policies, and when sellers must accept returns.',
    keyRights: [
      'Sellers must clearly display return/refund windows before checkout.',
      'Defective, damaged, or wrong items qualify for a full refund even on "non-returnable" items.',
      'Refunds to original payment methods must be processed within the stated timeline (typically 5-7 business days).',
    ],
    steps: [
      'Take unboxing photos or video if the package looks tampered with.',
      'Submit a return request inside the app/website before the window closes.',
      'Keep the pickup receipt or tracking number until the refund is credited.',
    ],
    example:
        'You ordered a pair of headphones marked "7-day replacement only," but the box arrived empty. You are entitled to a full refund, not just a replacement.',
  ),
  RefundTopic(
    id: 'travel_flight',
    title: 'Flight & Train Cancellation Refunds',
    category: 'Travel & Flights',
    icon: Icons.flight_takeoff_outlined,
    summary:
        'Know your rights when an airline or railway cancels, delays, or reschedules your trip.',
    keyRights: [
      'If the carrier cancels a flight, you can choose a full refund or an alternate flight at no extra cost.',
      'Significant schedule changes (usually 2+ hours) entitle you to a penalty-free refund.',
      'Convenience fees may be non-refundable unless the carrier caused the cancellation.',
    ],
    steps: [
      'Check the carrier\'s cancellation/delay notice and save a screenshot.',
      'Request a full refund to your original payment source rather than a travel voucher if you prefer cash.',
      'Escalate to the aviation/consumer helpline if the refund is delayed beyond 7-14 days.',
    ],
    example:
        'Your domestic flight is cancelled due to operational reasons. The airline offers a credit shell, but you can insist on a full refund to your bank card.',
  ),
  RefundTopic(
    id: 'digital_subs',
    title: 'App & Subscription Auto-Renewals',
    category: 'Digital Subscriptions',
    icon: Icons.subscriptions_outlined,
    summary:
        'How to handle unexpected auto-renewal charges and request refunds for unused digital subscriptions.',
    keyRights: [
      'Platforms must notify you before a free trial converts into a paid subscription.',
      'You can cancel auto-renewal anytime and keep access until the current billing period ends.',
      'Accidental renewals reported promptly (within 48 hours) are often eligible for a courtesy refund.',
    ],
    steps: [
      'Cancel the subscription immediately in your app store or account billing settings.',
      'Note the transaction ID and date of charge.',
      'Use the platform\'s "Report a Problem / Request a Refund" form.',
    ],
    example:
        'A 7-day free trial charged your card today because you forgot to cancel. Cancelling immediately and requesting a refund through the app store often succeeds.',
  ),
  RefundTopic(
    id: 'damaged_goods',
    title: 'Damaged or Defective Products',
    category: 'Damaged Goods',
    icon: Icons.broken_image_outlined,
    summary:
        'What to do when a product arrives broken, stops working early, or does not match its description.',
    keyRights: [
      'Products must be fit for their intended purpose and match advertised specifications.',
      'You do not have to accept store credit if the item was delivered damaged.',
      'Return shipping for defective goods is the seller\'s responsibility.',
    ],
    steps: [
      'Document the defect with clear photos/video and the order invoice.',
      'Contact seller support in writing (email or chat) so there is a timestamped record.',
      'If unresolved in 7 days, file a chargeback with your bank or a consumer complaint.',
    ],
    example:
        'A blender stops working on day 3. Even if the seller says "contact the brand," the platform is responsible for a prompt return or refund.',
  ),
  RefundTopic(
    id: 'upi_bank',
    title: 'Failed UPI & Card Transactions',
    category: 'Banking & UPI',
    icon: Icons.account_balance_outlined,
    summary:
        'Automatic reversal timelines when money is debited but the payment fails.',
    keyRights: [
      'Failed UPI/card transactions must be auto-reversed, typically within T+1 to T+5 business days.',
      'Banks may owe compensation per day for delays beyond the regulatory reversal window.',
      'Unauthorized transactions reported immediately have zero or limited liability.',
    ],
    steps: [
      'Save the UPI Reference Number (UTR) or bank transaction ID.',
      'Wait 24-48 hours for automatic reversal before raising a dispute.',
      'Raise a dispute in your banking/UPI app if not reversed, and escalate to the bank\'s grievance cell.',
    ],
    example:
        '₹1,500 was debited via UPI at a store, but the merchant\'s terminal showed "Failed." Keep the UTR and raise a dispute if it is not auto-credited within 24 hours.',
  ),
  RefundTopic(
    id: 'warranty_claims',
    title: 'Warranty vs. Return Policy',
    category: 'Warranties',
    icon: Icons.verified_outlined,
    summary:
        'Understand the difference between a seller\'s return window and a manufacturer\'s warranty.',
    keyRights: [
      'Return policies cover early defects or dissatisfaction; warranties cover manufacturing defects over months/years.',
      'Always keep a digital copy of the GST/tax invoice for warranty claims.',
      'Repeated failed repairs under warranty can justify a replacement or refund.',
    ],
    steps: [
      'Check whether you are still inside the seller\'s return window first (faster refund).',
      'If past the return window, locate the authorized service center and invoice.',
      'Collect a job sheet for every repair visit as proof.',
    ],
    example:
        'A laptop develops a screen fault after 4 months. It is outside the 7-day return window, so you claim free repair or replacement under the 1-year manufacturer warranty.',
  ),
];

/// Static offline multiple-choice quiz questions.
const List<QuizQuestion> kQuizQuestions = [
  QuizQuestion(
    question:
        'An online item marked "replacement only" arrives damaged or empty. What are you entitled to?',
    options: [
      'Nothing, because it is replacement-only',
      'A full refund to your original payment method',
      'Only a 50% store credit',
      'You must pay return shipping first',
    ],
    correctIndex: 1,
    explanation:
        'Defective, damaged, or wrong items qualify for a full refund even on replacement-only or non-returnable listings.',
  ),
  QuizQuestion(
    question:
        'If an airline cancels your domestic flight, what can you insist on?',
    options: [
      'Only a travel voucher valid for 30 days',
      'A full refund to your original payment source or an alternate flight',
      'A partial refund minus 50% cancellation fee',
      'Nothing if it was an operational issue',
    ],
    correctIndex: 1,
    explanation:
        'When the carrier cancels a flight, you have the right to choose a full refund or an alternate flight at no extra cost.',
  ),
  QuizQuestion(
    question:
        'Money is debited via UPI, but the merchant terminal shows "Failed." What should you save?',
    options: [
      'Only the store name',
      'The UPI Reference Number (UTR) or bank transaction ID',
      'Nothing, it cannot be tracked',
      'A photo of the cashier',
    ],
    correctIndex: 1,
    explanation:
        'Saving the UTR / transaction ID lets you track automatic reversal and raise a bank dispute if needed.',
  ),
  QuizQuestion(
    question:
        'What is the key difference between a return policy and a manufacturer warranty?',
    options: [
      'They are identical',
      'Return policies cover early returns/refunds; warranties cover manufacturing defects over months/years',
      'Warranties only cover accessories',
      'Return policies last 5 years',
    ],
    correctIndex: 1,
    explanation:
        'Return windows handle immediate returns/refunds, while warranties cover manufacturing defects for a longer period.',
  ),
  QuizQuestion(
    question:
        'A free trial auto-renewed today without you intending to keep it. What is the best first step?',
    options: [
      'Delete the app from your phone',
      'Cancel the subscription in billing settings and request a refund promptly',
      'Wait 30 days before contacting support',
      'Block your bank card permanently',
    ],
    correctIndex: 1,
    explanation:
        'Cancelling immediately stops future charges, and prompt refund requests (within 48 hours) are often approved.',
  ),
];
