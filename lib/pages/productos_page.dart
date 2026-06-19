import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../utils/neon_theme.dart';
import '../widgets/neon_box.dart';
import '../widgets/glow_text.dart';
import 'resumen_page.dart';

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: NeonColors.bg,
            expandedHeight: 130,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      NeonColors.primary.withOpacity(0.12),
                      NeonColors.bg,
                    ],
                  ),
                ),
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: GlowText(
                  'NEON PAY',
                  style: TextStyle(
                    color: NeonColors.textWhite,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 6,
                  ),
                ),
              ),
              centerTitle: true,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Text(
                'SELECCIONA UN PRODUCTO',
                style: TextStyle(
                  color: NeonColors.textMuted,
                  fontSize: 11,
                  letterSpacing: 3,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) => _ProductCard(producto: productos[i]),
                childCount: productos.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.9,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final Producto producto;
  const _ProductCard({required this.producto});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.93,
      upperBound: 1.0,
    )..value = 1.0;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.reverse(),
      onTapUp: (_) {
        _ctrl.forward();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResumenPage(producto: widget.producto),
          ),
        );
      },
      onTapCancel: () => _ctrl.forward(),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, child) => Transform.scale(scale: _ctrl.value, child: child),
        child: NeonBox(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(widget.producto.emoji, style: const TextStyle(fontSize: 42)),
              const SizedBox(height: 12),
              Text(
                widget.producto.nombre,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: NeonColors.textWhite,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: NeonColors.accent.withOpacity(0.6)),
                  boxShadow: [
                    BoxShadow(color: NeonColors.accent.withOpacity(0.3), blurRadius: 8),
                  ],
                ),
                child: GlowText(
                  '\$${widget.producto.precio.toStringAsFixed(0)}',
                  glowColor: NeonColors.accent,
                  style: const TextStyle(
                    color: NeonColors.textWhite,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}