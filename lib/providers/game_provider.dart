import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Game State
class GameState {
  final List<String> board;      // 9 cells: "", "X", "O"
  final String currentPlayer;    // "X" or "O"
  final String? winner;          // null, "Player Name" or "Draw"
  final String playerXName;      // Name of Player X
  final String playerOName;      // Name of Player O

  String get resultMessage =>
      winner == null ? "" : winner == "Draw" ? "It's a Draw!" : "$winner Wins!";

  GameState({
    required this.board,
    required this.currentPlayer,
    this.winner,
    this.playerXName = "Player X",
    this.playerOName = "Player O",
  });

  GameState copyWith({
    List<String>? board,
    String? currentPlayer,
    String? winner,
    String? playerXName,
    String? playerOName,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      winner: winner ?? this.winner,
      playerXName: playerXName ?? this.playerXName,
      playerOName: playerOName ?? this.playerOName,
    );
  }
}

/// Game Notifier
class GameNotifier extends StateNotifier<GameState> {
  GameNotifier() : super(GameState(board: List.filled(9, ""), currentPlayer: "X"));

  /// Make a move at index
  void makeMove(int index) {
    if (state.board[index] != "" || state.winner != null) return;

    final newBoard = List<String>.from(state.board);
    newBoard[index] = state.currentPlayer;

    final winner = _checkWinner(newBoard);

    state = state.copyWith(
      board: newBoard,
      currentPlayer: state.currentPlayer == "X" ? "O" : "X",
      winner: winner,
    );
  }

  /// Reset the game
  void resetGame() {
    state = GameState(
      board: List.filled(9, ""),
      currentPlayer: "X",
      playerXName: state.playerXName,
      playerOName: state.playerOName,
    );
  }

  /// Set player names
  void setPlayerNames({required String playerX, required String playerO}) {
    state = state.copyWith(playerXName: playerX, playerOName: playerO);
  }

  /// Check for winner or draw
  String? _checkWinner(List<String> board) {
    const winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // columns
      [0, 4, 8], [2, 4, 6],            // diagonals
    ];

    for (var pattern in winPatterns) {
      final a = board[pattern[0]];
      final b = board[pattern[1]];
      final c = board[pattern[2]];
      if (a != "" && a == b && b == c) {
        // Return player name instead of X/O
        return a == "X" ? state.playerXName : state.playerOName;
      }
    }

    if (!board.contains("")) return "Draw";
    return null;
  }
}

/// Riverpod provider
final gameProvider = StateNotifierProvider<GameNotifier, GameState>(
  (ref) => GameNotifier(),
);
