import 'package:flutter/material.dart';
import 'package:game_tebak_1/screen/how_to_play_step.dart';
import 'package:game_tebak_1/screen/level_option.dart';
import 'package:game_tebak_1/screen/menu_button.dart';
import 'package:game_tebak_1/screen/score_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.orange.shade100, Colors.yellow.shade100],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  
                  // Game Title
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          '🎮',
                          style: TextStyle(fontSize: 80),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Tebak Suara',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                        const Text(
                          'Binatang',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tebak jenis binatang dari suaranya',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.orange.shade600,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Menu Buttons
                  MenuButton(
                    icon: Icons.play_circle,
                    title: 'Mulai Game',
                    subtitle: 'Mainkan game sekarang',
                    onTap: () {
                      Navigator.pushNamed(context, '/game');
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  MenuButton(
                    icon: Icons.layers,
                    title: 'Pilih Level',
                    subtitle: 'Mudah, Sedang, Sulit',
                    onTap: () {
                      _showLevelDialog(context);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  MenuButton(
                    icon: Icons.star,
                    title: 'Skor Tertinggi',
                    subtitle: 'Lihat rekor terbaik Anda',
                    onTap: () {
                      _showHighScoreDialog(context);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  MenuButton(
                    icon: Icons.help_center,
                    title: 'Cara Bermain',
                    subtitle: 'Pelajari aturan permainan',
                    onTap: () {
                      _showHowToPlayDialog(context);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  MenuButton(
                    icon: Icons.settings,
                    title: 'Pengaturan',
                    subtitle: 'Atur suara dan musik',
                    onTap: () {
                      _showSettingsDialog(context);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  MenuButton(
                    icon: Icons.exit_to_app,
                    title: 'Keluar',
                    subtitle: 'Tutup aplikasi',
                    isExit: true,
                    onTap: () {
                      _showExitDialog(context);
                    },
                  ),
                  
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLevelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pilih Level 📊'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LevelOption(
              level: 'MUDAH',
              description: '10 soal, waktu tak terbatas',
              emoji: '🌱',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/game', arguments: {'level': 'mudah'});
              },
            ),
            const SizedBox(height: 12),
            LevelOption(
              level: 'SEDANG',
              description: '15 soal, waktu terbatas',
              emoji: '🌿',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/game', arguments: {'level': 'sedang'});
              },
            ),
            const SizedBox(height: 12),
            LevelOption(
              level: 'SULIT',
              description: '20 soal, waktu sangat terbatas',
              emoji: '🔥',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/game', arguments: {'level': 'sulit'});
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
        ],
      ),
    );
  }

  void _showHighScoreDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Skor Tertinggi 🏆'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScoreItem(rank: 1, name: 'Anda', score: 95),
            ScoreItem(rank: 2, name: 'Teman', score: 85),
            ScoreItem(rank: 3, name: 'Pemain', score: 75),
            ScoreItem(rank: 4, name: 'Master', score: 65),
            ScoreItem(rank: 5, name: 'Player', score: 55),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showHowToPlayDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cara Bermain 📖'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HowToPlayStep(
                number: 1,
                title: 'Dengarkan Suara',
                description: 'Perhatikan deskripsi suara binatang yang ditampilkan',
              ),
              const SizedBox(height: 12),
              HowToPlayStep(
                number: 2,
                title: 'Pilih Jawaban',
                description: 'Tap salah satu dari 4 pilihan binatang',
              ),
              const SizedBox(height: 12),
              HowToPlayStep(
                number: 3,
                title: 'Lihat Hasil',
                description: 'Cek apakah jawaban Anda benar atau salah',
              ),
              const SizedBox(height: 12),
              HowToPlayStep(
                number: 4,
                title: 'Pelajari Fakta',
                description: 'Baca fakta menarik tentang binatang tersebut',
              ),
              const SizedBox(height: 12),
              HowToPlayStep(
                number: 5,
                title: 'Hitung Skor',
                description: 'Catat berapa banyak jawaban benar Anda',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Pengaturan ⚙️'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Suara Efek', style: TextStyle(fontSize: 16)),
                  Switch(
                    value: true,
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Musik Latar', style: TextStyle(fontSize: 16)),
                  Switch(
                    value: true,
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Notifikasi', style: TextStyle(fontSize: 16)),
                  Switch(
                    value: true,
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Mode Gelap', style: TextStyle(fontSize: 16)),
                  Switch(
                    value: false,
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Versi Aplikasi',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '1.0.0',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        ),
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar? 👋'),
        content: const Text('Apakah Anda yakin ingin menutup aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Exit the app
              // You can use: exit(0); from 'dart:io'
            },
            child: const Text('Ya, Keluar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
