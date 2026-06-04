import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/ticket_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _blobController;
  late AnimationController _fadeController;
  late Animation<double> _blobScale;
  late Animation<double> _fadeIn;
  late Animation<double> _fadeOut;
  bool _showSecondPhase = false;

  @override
  void initState() {
    super.initState();

    _blobController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _blobScale = Tween<double>(begin: 1.0, end: 12.0).animate(
      CurvedAnimation(parent: _blobController, curve: Curves.easeInOut),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _blobController, curve: const Interval(0.0, 0.5)),
    );

    _startAnimationSequence();
  }

  Future<void> _startAnimationSequence() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _blobController.forward();
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() => _showSecondPhase = true);
    _fadeController.forward();
    
    await Future.wait([
      Future.delayed(const Duration(milliseconds: 2000)),
      _fetchSupabaseData(),
    ]);

    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  Future<void> _fetchSupabaseData() async {
    try {
      final supabase = Supabase.instance.client;
      final response = await supabase.from('tickets').select();
      
      final List<TicketModel> fetchedTickets = (response as List).map((data) => TicketModel(
        id: data['id'] ?? '',
        ticketNumber: data['ticket_number'] ?? '',
        fullName: data['full_name'] ?? '',
        location: data['location'] ?? '',
        problemDetail: data['problem_detail'] ?? '',
        status: data['status'] ?? 'unsolved',
        createdAt: DateTime.tryParse(data['created_at'] ?? '') ?? DateTime.now(),
        imageUrl: data['image_url'],
        assignedTo: data['assigned_to'],
      )).toList();

      if (fetchedTickets.isNotEmpty) {
        DummyData.helpdeskTickets = fetchedTickets.where((t) => t.status != 'finished').toList();
        DummyData.userTickets = fetchedTickets;
      }
    } catch (e) {
      debugPrint('Error fetching Supabase: $e');
    }
  }

  @override
  void dispose() {
    _blobController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          if (!_showSecondPhase) _buildPhase1(),
          if (_showSecondPhase) _buildPhase2(),
        ],
      ),
    );
  }

  Widget _buildPhase1() {
    return AnimatedBuilder(
      animation: _blobController,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(gradient: AppColors.splashGradient),
          child: Stack(
            children: [
              ..._buildDecorativeCircles(),
              Center(
                child: Transform.scale(
                  scale: _blobScale.value,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(70),
                    ),
                    child: _blobScale.value < 3
                        ? Center(
                            child: FadeTransition(
                              opacity: _fadeOut,
                              child: const Icon(Icons.confirmation_number_outlined, size: 60, color: Colors.white),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPhase2() {
    return FadeTransition(
      opacity: _fadeIn,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(20)),
                child: const Icon(Icons.confirmation_number_outlined, size: 44, color: AppColors.primary),
              ),
              const SizedBox(height: 20),
              const Text('E-Ticket', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 1.2)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildDecorativeCircles() {
    final h = MediaQuery.of(context).size.height;
    return [
      Positioned(top: -40, right: -40, child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.08)))),
      Positioned(bottom: -30, left: -30, child: Container(width: 140, height: 140, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.06)))),
      Positioned(top: h * 0.2, left: 30, child: Container(width: 20, height: 20, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.15)))),
      Positioned(top: h * 0.3, right: 50, child: Container(width: 12, height: 12, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.2)))),
      Positioned(bottom: h * 0.25, right: 30, child: Container(width: 16, height: 16, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.12)))),
    ];
  }
}
