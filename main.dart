import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NivyApp());
}

class NivyCipherEngine {
  static final String _sessionSalt = _generateSalt(24);

  static String _generateSalt(int len) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#%';
    final rnd = Random.secure();
    return List.generate(len, (_) => chars[rnd.nextInt(chars.length)]).join();
  }

  static String encryptText(String plainText) {
    final inputBytes = utf8.encode(plainText);
    final keyBytes = utf8.encode(_sessionSalt);
    final out = List.generate(
      inputBytes.length,
      (i) => inputBytes[i] ^ keyBytes[i % keyBytes.length] ^ ((i * 19) & 0xFF),
    );
    return base64Url.encode(out);
  }

  static String decryptText(String cipherPayload) {
    try {
      final cipherBytes = base64Url.decode(cipherPayload);
      final keyBytes = utf8.encode(_sessionSalt);
      final out = List.generate(
        cipherBytes.length,
        (i) =>
            cipherBytes[i] ^ keyBytes[i % keyBytes.length] ^ ((i * 19) & 0xFF),
      );
      return utf8.decode(out);
    } catch (_) {
      return '[Encrypted Payload]';
    }
  }
}

class NivyApp extends StatefulWidget {
  const NivyApp({super.key});

  @override
  State createState() => _NivyAppState();
}

class _NivyAppState extends State {
  String _lang = 'EN';

  final Map _i18n = const {
    'EN': {
      'chat': 'Chat',
      'games': 'Games',
      'songs': 'Songs',
      'reels': 'Reels',
      'rewards': 'Benefits',
    },
    'TE': {
      'chat': 'Chat',
      'games': 'Games',
      'songs': 'Songs',
      'reels': 'Reels',
      'rewards': 'Benefits',
    },
    'HI': {
      'chat': 'Chat',
      'games': 'Games',
      'songs': 'Songs',
      'reels': 'Reels',
      'rewards': 'Benefits',
    },
    'TA': {
      'chat': 'Chat',
      'games': 'Games',
      'songs': 'Songs',
      'reels': 'Reels',
      'rewards': 'Benefits',
    },
    'KN': {
      'chat': 'Chat',
      'games': 'Games',
      'songs': 'Songs',
      'reels': 'Reels',
      'rewards': 'Benefits',
    },
    'ML': {
      'chat': 'Chat',
      'games': 'Games',
      'songs': 'Songs',
      'reels': 'Reels',
      'rewards': 'Benefits',
    },
    'ES': {
      'chat': 'Chat',
      'games': 'Juegos',
      'songs': 'Musica',
      'reels': 'Reels',
      'rewards': 'Bonos',
    },
    'FR': {
      'chat': 'Chat',
      'games': 'Jeux',
      'songs': 'Musique',
      'reels': 'Reels',
      'rewards': 'Bonus',
    },
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NIVY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB84DFF),
          secondary: Color(0xFFFF5E8E),
          tertiary: Color(0xFF00F0FF),
        ),
      ),
      home: NivyVaultGate(
        lang: _lang,
        labels: Map.from(_i18n[_lang]),
        onLangChange: (val) => setState(() => _lang = val),
      ),
    );
  }
}

class NivyVaultGate extends StatefulWidget {
  final String lang;
  final Map labels;
  final Function(String) onLangChange;

  const NivyVaultGate({
    super.key,
    required this.lang,
    required this.labels,
    required this.onLangChange,
  });

  @override
  State createState() => _NivyVaultGateState();
}

class _NivyVaultGateState extends State<NivyVaultGate> {
  bool _unlocked = false;
  final TextEditingController _pinController = TextEditingController();
  String _pinError = '';

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _verifyPin() {
    if (_pinController.text.trim() == '1412') {
      HapticFeedback.mediumImpact();
      setState(() {
        _unlocked = true;
        _pinError = '';
        _pinController.clear();
      });
    } else {
      HapticFeedback.heavyImpact();
      setState(() => _pinError = 'Wrong PIN! Default PIN is 1412');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_unlocked) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1F1147), Color(0xFF3B185F), Color(0xFF0F2942)],
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: _AuroraCard(
                glowColor: const Color(0xFF00F0FF),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFFB84DFF), Color(0xFF00F0FF)],
                        ),
                      ),
                      child: const Icon(
                        Icons.shield_rounded,
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'NIVY PRIVACY VAULT',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Encrypted World - Enter PIN (Default: 1412)',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: _pinController,
                      obscureText: true,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        letterSpacing: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        hintText: '1412',
                        hintStyle: const TextStyle(
                          color: Colors.white24,
                          letterSpacing: 6,
                        ),
                        filled: true,
                        fillColor: Colors.black38,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => _verifyPin(),
                    ),
                    if (_pinError.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        _pinError,
                        style: const TextStyle(
                          color: Color(0xFFFF6B8B),
                          fontSize: 12,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00F0FF),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: _verifyPin,
                        child: const Text(
                          'Unlock NIVYVERSE',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return NivyVerseHome(
      lang: widget.lang,
      labels: widget.labels,
      onLangChange: widget.onLangChange,
      onLockNow: () => setState(() => _unlocked = false),
    );
  }
}

class NivyVerseHome extends StatefulWidget {
  final String lang;
  final Map labels;
  final Function(String) onLangChange;
  final VoidCallback onLockNow;

  const NivyVerseHome({
    super.key,
    required this.lang,
    required this.labels,
    required this.onLangChange,
    required this.onLockNow,
  });

  @override
  State createState() => _NivyVerseHomeState();
}

class _NivyVerseHomeState extends State<NivyVerseHome> {
  int _tab = 0;
  int _heartTaps = 1;
  bool _showCipher = false;
  int _creatorCoins = 100;
  int _invitedUsers = 1;

  final TextEditingController _msgController = TextEditingController();
  final TextEditingController _newUserController = TextEditingController();
  final List _encryptedChat = [];

  @override
  void initState() {
    super.initState();
    _encryptedChat.add({
      'sender': 'Nivy',
      'cipher': NivyCipherEngine.encryptText(
        'Welcome to NIVYVERSE! Safe, colorful & private world.',
      ),
    });
  }

  @override
  void dispose() {
    _msgController.dispose();
    _newUserController.dispose();
    super.dispose();
  }

  void _sendMsg() {
    final txt = _msgController.text.trim();
    if (txt.isEmpty) return;
    setState(() {
      _encryptedChat.add({
        'sender': 'Baba',
        'cipher': NivyCipherEngine.encryptText(txt),
      });
      _msgController.clear();
    });
  }

  Widget _getCurrentScreen() {
    switch (_tab) {
      case 0:
        return _buildChatTab();
      case 1:
        return const NivyGameWorldTab();
      case 2:
        return const NivyFreeSongsTab();
      case 3:
        return const NivyCleanReelsTab();
      default:
        return _buildBenefitsTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    final labels = widget.labels;
    const langs = ['EN', 'TE', 'HI', 'TA', 'KN', 'ML', 'ES', 'FR'];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A103C), Color(0xFF28174C), Color(0xFF0E2439)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Vibrant Header Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF5E8E),
                            Color(0xFFB84DFF),
                            Color(0xFF00F0FF),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'N',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 19,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NIVYVERSE',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                            letterSpacing: 1.3,
                          ),
                        ),
                        Text(
                          'Encrypted & Safe Space',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF00F0FF),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Lock Vault',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white10,
                      ),
                      onPressed: widget.onLockNow,
                      icon: const Icon(
                        Icons.lock_rounded,
                        color: Color(0xFFFF5E8E),
                        size: 19,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          value: widget.lang,
                          dropdownColor: const Color(0xFF241744),
                          icon: const Icon(
                            Icons.language,
                            color: Color(0xFF00F0FF),
                            size: 17,
                          ),
                          items: langs
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(
                                    c,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) widget.onLangChange(v.toString());
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: _getCurrentScreen()),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        backgroundColor: const Color(0xFF140D2E),
        selectedItemColor: const Color(0xFF00F0FF),
        unselectedItemColor: Colors.white60,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.chat_bubble_rounded),
            label: labels['chat'],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.sports_esports_rounded),
            label: labels['games'],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.music_note_rounded),
            label: labels['songs'],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.play_circle_fill_rounded),
            label: labels['reels'],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.card_giftcard_rounded),
            label: labels['rewards'],
          ),
        ],
      ),
    );
  }

  Widget _buildChatTab() {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Private Encrypted Chat',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              TextButton.icon(
                onPressed: () => setState(() => _showCipher = !_showCipher),
                icon: Icon(
                  _showCipher ? Icons.visibility_off : Icons.code,
                  size: 15,
                  color: const Color(0xFF00F0FF),
                ),
                label: Text(
                  _showCipher ? 'Hide Cipher' : 'Inspect Cipher',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF00F0FF),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _encryptedChat.length,
              itemBuilder: (_, i) {
                final item = _encryptedChat[i];
                final isMe = item['sender'] == 'Baba';
                final text = _showCipher
                    ? item['cipher'].toString()
                    : NivyCipherEngine.decryptText(item['cipher'].toString());
                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isMe
                            ? [const Color(0xFF7B2CBF), const Color(0xFF5A189A)]
                            : [
                                const Color(0xFF1D3557),
                                const Color(0xFF264653),
                              ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Text(
                      '${item['sender']}: $text',
                      style: TextStyle(
                        fontSize: _showCipher ? 10 : 14,
                        fontFamily: _showCipher ? 'monospace' : null,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5E8E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              setState(() => _heartTaps++);
            },
            child: Text('Send Heart-Tap ($_heartTaps)'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _msgController,
                  decoration: InputDecoration(
                    hintText: 'Write an encrypted message...',
                    filled: true,
                    fillColor: Colors.white10,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _sendMsg(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFF00F0FF),
                ),
                onPressed: _sendMsg,
                icon: const Icon(Icons.send_rounded, color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _AuroraCard(
          glowColor: const Color(0xFFFFD166),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.workspace_premium_rounded,
                    color: Color(0xFFFFD166),
                    size: 28,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Creator & Owner Benefits',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Creator Wallet: $_creatorCoins NIVY Coins',
                style: const TextStyle(
                  color: Color(0xFF00F0FF),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Active Invited Users: $_invitedUsers',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 8),
              const Text(
                'Invite Code: NIVY-BABA-2026\nEvery new user login rewards you +50 Creator Coins!',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _AuroraCard(
          glowColor: const Color(0xFFB84DFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'New User Login Bonus',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _newUserController,
                decoration: InputDecoration(
                  hintText: 'Enter new user name (e.g. Nivy)',
                  filled: true,
                  fillColor: Colors.black26,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00F0FF),
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  final name = _newUserController.text.trim();
                  if (name.isEmpty) return;
                  setState(() {
                    _invitedUsers++;
                    _creatorCoins += 50;
                    _newUserController.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '$name joined! +50 Coins added to your Creator Wallet!',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text(
                  'Claim +50 Coins Login Reward',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// ---------------------------------------------------------------------------
/// NIVY GAME WORLD (AUTO-STARTING DINO HUNT + SLIDING MIND PUZZLE)
/// ---------------------------------------------------------------------------
class NivyGameWorldTab extends StatefulWidget {
  const NivyGameWorldTab({super.key});

  @override
  State createState() => _NivyGameWorldTabState();
}

class _NivyGameWorldTabState extends State<NivyGameWorldTab> {
  int _selectedGame = 0;

  // Dino Safari (Nokia Snake style)
  static const int _gridSize = 9;
  List _dinoBody = [40, 39, 38];
  int _animalPos = 43;
  int _animalIdx = 0;
  final List _animals = ['🐇', '🦌', '🐥', '🐢', '🐿️'];
  String _dir = 'RIGHT';
  int _score = 0;
  bool _running = true;
  Timer? _timer;

  // Sliding Mind Puzzle
  List _tiles = [1, 2, 3, 4, 5, 6, 7, 0, 8];
  int _moves = 0;

  @override
  void initState() {
    super.initState();
    _startDinoLoop();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startDinoLoop() {
    _timer?.cancel();
    _running = true;
    _timer = Timer.periodic(
      const Duration(milliseconds: 360),
      (_) => _stepDino(),
    );
  }

  void _restartDino() {
    setState(() {
      _dinoBody = [40, 39, 38];
      _dir = 'RIGHT';
      _score = 0;
      _spawnAnimal();
    });
    _startDinoLoop();
  }

  void _spawnAnimal() {
    final rnd = Random();
    int p = rnd.nextInt(_gridSize * _gridSize);
    while (_dinoBody.contains(p)) {
      p = rnd.nextInt(_gridSize * _gridSize);
    }
    _animalPos = p;
    _animalIdx = rnd.nextInt(_animals.length);
  }

  void _stepDino() {
    if (!mounted || !_running || _selectedGame != 0) return;
    setState(() {
      int head = _dinoBody.first;
      int next = head;

      if (_dir == 'RIGHT') {
        next = (head % _gridSize == _gridSize - 1)
            ? head - (_gridSize - 1)
            : head + 1;
      } else if (_dir == 'LEFT') {
        next = (head % _gridSize == 0) ? head + (_gridSize - 1) : head - 1;
      } else if (_dir == 'UP') {
        next = (head - _gridSize < 0)
            ? head + (_gridSize * (_gridSize - 1))
            : head - _gridSize;
      } else if (_dir == 'DOWN') {
        next = (head + _gridSize >= _gridSize * _gridSize)
            ? head % _gridSize
            : head + _gridSize;
      }

      if (_dinoBody.contains(next)) {
        _running = false;
        _timer?.cancel();
        return;
      }

      _dinoBody.insert(0, next);
      if (next == _animalPos) {
        HapticFeedback.lightImpact();
        _score += 10;
        _spawnAnimal();
      } else {
        _dinoBody.removeLast();
      }
    });
  }

  void _tapTile(int index) {
    int emptyIdx = _tiles.indexOf(0);
    int r1 = index ~/ 3, c1 = index % 3;
    int r2 = emptyIdx ~/ 3, c2 = emptyIdx % 3;
    if ((r1 - r2).abs() + (c1 - c2).abs() == 1) {
      HapticFeedback.selectionClick();
      setState(() {
        _tiles[emptyIdx] = _tiles[index];
        _tiles[index] = 0;
        _moves++;
      });
    }
  }

  void _shufflePuzzle() {
    setState(() {
      _tiles = [1, 2, 3, 4, 5, 6, 7, 8, 0];
      final rnd = Random();
      for (int i = 0; i < 25; i++) {
        int emptyIdx = _tiles.indexOf(0);
        List n = [];
        if (emptyIdx % 3 > 0) n.add(emptyIdx - 1);
        if (emptyIdx % 3 < 2) n.add(emptyIdx + 1);
        if (emptyIdx ~/ 3 > 0) n.add(emptyIdx - 3);
        if (emptyIdx ~/ 3 < 2) n.add(emptyIdx + 3);
        int pick = n[rnd.nextInt(n.length)];
        _tiles[emptyIdx] = _tiles[pick];
        _tiles[pick] = 0;
      }
      _moves = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final solved = _tiles.join(',') == '1,2,3,4,5,6,7,8,0';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF5E8E), Color(0xFFB84DFF)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'NIVY GAME WORLD',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedGame == 0
                        ? const Color(0xFF00F0FF)
                        : Colors.white12,
                    foregroundColor: _selectedGame == 0
                        ? Colors.black
                        : Colors.white,
                  ),
                  onPressed: () {
                    setState(() => _selectedGame = 0);
                    _startDinoLoop();
                  },
                  child: const Text(
                    'Dino Hunt (Nokia)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedGame == 1
                        ? const Color(0xFF00F0FF)
                        : Colors.white12,
                    foregroundColor: _selectedGame == 1
                        ? Colors.black
                        : Colors.white,
                  ),
                  onPressed: () {
                    _timer?.cancel();
                    setState(() => _selectedGame = 1);
                  },
                  child: const Text(
                    'Mind Puzzle',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_selectedGame == 0)
            _AuroraCard(
              glowColor: const Color(0xFF00F0FF),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Score: $_score',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00F0FF),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5E8E),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _restartDino,
                        child: Text(
                          _running ? 'Restart' : 'Game Over - Play Again',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 252,
                    height: 252,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E1726),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF00F0FF),
                        width: 2,
                      ),
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _gridSize * _gridSize,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _gridSize,
                          ),
                      itemBuilder: (_, idx) {
                        bool isHead = _dinoBody.first == idx;
                        bool isBody = _dinoBody.contains(idx);
                        bool isAnimal = _animalPos == idx;
                        return Container(
                          margin: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: isHead
                                ? const Color(0xFFFF5E8E)
                                : isBody
                                ? const Color(0xFF00F0FF).withOpacity(0.45)
                                : Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Center(
                            child: Text(
                              isHead
                                  ? '🦖'
                                  : isAnimal
                                  ? _animals[_animalIdx]
                                  : '',
                              style: const TextStyle(fontSize: 15),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Nokia D-Pad Buttons
                  Column(
                    children: [
                      IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF3B185F),
                        ),
                        onPressed: () {
                          if (_dir != 'DOWN') _dir = 'UP';
                        },
                        icon: const Icon(
                          Icons.keyboard_arrow_up_rounded,
                          size: 28,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: const Color(0xFF3B185F),
                            ),
                            onPressed: () {
                              if (_dir != 'RIGHT') _dir = 'LEFT';
                            },
                            icon: const Icon(
                              Icons.keyboard_arrow_left_rounded,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 40),
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: const Color(0xFF3B185F),
                            ),
                            onPressed: () {
                              if (_dir != 'LEFT') _dir = 'RIGHT';
                            },
                            icon: const Icon(
                              Icons.keyboard_arrow_right_rounded,
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF3B185F),
                        ),
                        onPressed: () {
                          if (_dir != 'UP') _dir = 'DOWN';
                        },
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            _AuroraCard(
              glowColor: const Color(0xFFB84DFF),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Moves: $_moves',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _shufflePuzzle,
                        child: const Text('Shuffle'),
                      ),
                    ],
                  ),
                  if (solved)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        'Puzzle Solved! Awesome!',
                        style: TextStyle(
                          color: Color(0xFF00F0FF),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 230,
                    height: 230,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 9,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 6,
                            mainAxisSpacing: 6,
                          ),
                      itemBuilder: (_, idx) {
                        int val = _tiles[idx];
                        if (val == 0) return const SizedBox.shrink();
                        return GestureDetector(
                          onTap: () => _tapTile(idx),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF5E8E), Color(0xFF00F0FF)],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: Text(
                                '$val',
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// FREE ALL-LANGUAGE SONGS + LYRICS PLAYER
/// ---------------------------------------------------------------------------
class NivyFreeSongsTab extends StatefulWidget {
  const NivyFreeSongsTab({super.key});

  @override
  State createState() => _NivyFreeSongsTabState();
}

class _NivyFreeSongsTabState extends State<NivyFreeSongsTab> {
  int _playingIdx = 0;

  final List _songs = const [
    {
      'title': 'Neon Sunrise (Peaceful Vibe)',
      'lang': 'English',
      'lyrics':
          'Golden light across the quiet sea,\nEvery step brings calm and energy,\nIn this world of stars and harmony,\nPeace begins right here with you and me.',
    },
    {
      'title': 'Andamaina Lokam (Melodious)',
      'lang': 'Telugu',
      'lyrics':
          'Chiru navvula vekuva velugullo,\nManasu paade madhura geetham,\nSneham tho nindina ee kshanam,\nNivyverse lo anandame prathi dinam.',
    },
    {
      'title': 'Khushiyon Ka Safar (Acoustic)',
      'lang': 'Hindi',
      'lyrics':
          'Nayi subah ki roshni ke saath,\nChalte rahein hum haathon mein haath,\nHar pal mein hai ek nayi umeed,\nDil se nikle khushiyon ke geet.',
    },
    {
      'title': 'Vaanavil Isai (Calm Breeze)',
      'lang': 'Tamil / Kannada / Malayalam',
      'lyrics':
          'Iniya kaalai thendral veesudhe,\nPudhiya kanavugal malargiradhe,\nAnbum magizhchiyum endrum nilaikkume.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _songs.length,
      itemBuilder: (_, idx) {
        final song = _songs[idx];
        final isPlaying = _playingIdx == idx;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _AuroraCard(
            glowColor: isPlaying
                ? const Color(0xFF00F0FF)
                : const Color(0xFFB84DFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: isPlaying
                            ? const Color(0xFFFF5E8E)
                            : const Color(0xFF00F0FF),
                      ),
                      onPressed: () {
                        SystemSound.play(SystemSoundType.click);
                        setState(() => _playingIdx = isPlaying ? -1 : idx);
                      },
                      icon: Icon(
                        isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            song['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Free Stream - ${song['lang']}',
                            style: const TextStyle(
                              color: Color(0xFF00F0FF),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (isPlaying) ...[
                  const Divider(color: Colors.white24, height: 18),
                  const Text(
                    'Lyrics:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFD166),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    song['lyrics'],
                    style: const TextStyle(color: Colors.white, height: 1.45),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

/// ---------------------------------------------------------------------------
/// FULL-SCREEN SWIPEABLE VALUABLE ENGLISH REELS (NO ADULT CONTENT)
/// ---------------------------------------------------------------------------
class NivyCleanReelsTab extends StatefulWidget {
  const NivyCleanReelsTab({super.key});

  @override
  State createState() => _NivyCleanReelsTabState();
}

class _NivyCleanReelsTabState extends State<NivyCleanReelsTab> {
  final List _likes = [124, 310, 542, 418];

  final List _reels = const [
    {
      'tag': 'ENGLISH WISDOM REEL • 1/4',
      'title': 'The 5-Minute Morning Rule',
      'body':
          'Start your morning without checking social noise. Drink water, walk in sunlight, and focus on one meaningful goal that builds your future.',
      'c1': Color(0xFF3A0CA3),
      'c2': Color(0xFF7209B7),
    },
    {
      'tag': 'SCIENCE & NATURE SHORT • 2/4',
      'title': 'Why Ocean Waves Calm the Brain',
      'body':
          'Rhythmic wave sounds naturally slow down stress patterns and improve deep focus within 60 seconds. Nature is the best healer.',
      'c1': Color(0xFF005F73),
      'c2': Color(0xFF0A9396),
    },
    {
      'tag': 'POSITIVE MINDSET REEL • 3/4',
      'title': 'Protect Your Peace & Privacy',
      'body':
          'A small circle of genuine people and a peaceful mind are worth more than a noisy crowd. Choose quality over noise.',
      'c1': Color(0xFF9B2226),
      'c2': Color(0xFFBB3E03),
    },
    {
      'tag': 'DAILY SUCCESS HABIT • 4/4',
      'title': 'Consistency Beats Intensity',
      'body':
          'Small daily steps—walking 30 minutes, learning 10 minutes, staying hydrated—transform your health and confidence effortlessly.',
      'c1': Color(0xFF1D3557),
      'c2': Color(0xFF457B9D),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: _reels.length,
      itemBuilder: (_, idx) {
        final item = _reels[idx];
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [item['c1'], item['c2']],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white30, width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.verified_rounded,
                      color: Color(0xFF00F0FF),
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item['tag'],
                      style: const TextStyle(
                        color: Color(0xFF00F0FF),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  item['title'],
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  item['body'],
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Swipe Up for Next Reel ⬆',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        setState(() => _likes[idx]++);
                      },
                      icon: const Icon(
                        Icons.favorite_rounded,
                        color: Color(0xFFFF5E8E),
                        size: 18,
                      ),
                      label: Text('${_likes[idx]}'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AuroraCard extends StatelessWidget {
  final Widget child;
  final Color glowColor;
  const _AuroraCard({required this.child, required this.glowColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF281952), Color(0xFF172A45)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: glowColor.withOpacity(0.45), width: 1.2),
      ),
      child: child,
    );
  }
}
