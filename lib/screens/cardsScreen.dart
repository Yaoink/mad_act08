import 'package:act08/repositories/folder_repository.dart';
import 'package:flutter/material.dart';
import '../repositories/card_repository.dart';
import '../repositories/folder_repository.dart';
import '../models/card.dart';

class CardsScreen extends StatefulWidget {

  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  final CardRepository _cardRepository = CardRepository();
  final FolderRepository _folderRepository = FolderRepository();
  List _cards = [];

  @override
  void initState() {
    super.initState();
    _loadCards();}

  Future<void> _loadCards() async {
    final cards = await _cardRepository.getCardsByFolderId(widget.folder.id!);
    setState(() {
      _cards = cards;
    });
  }
}