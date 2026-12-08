// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CardsTable extends Cards with TableInfo<$CardsTable, Card> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _setIdMeta = const VerificationMeta('setId');
  @override
  late final GeneratedColumn<String> setId = GeneratedColumn<String>(
      'set_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
      'game_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
      'number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rarityMeta = const VerificationMeta('rarity');
  @override
  late final GeneratedColumn<String> rarity = GeneratedColumn<String>(
      'rarity', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cardTypeMeta =
      const VerificationMeta('cardType');
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
      'card_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imageUrlMeta =
      const VerificationMeta('imageUrl');
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
      'image_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _marketPriceMeta =
      const VerificationMeta('marketPrice');
  @override
  late final GeneratedColumn<double> marketPrice = GeneratedColumn<double>(
      'market_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _attributesMeta =
      const VerificationMeta('attributes');
  @override
  late final GeneratedColumn<String> attributes = GeneratedColumn<String>(
      'attributes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        setId,
        gameId,
        number,
        name,
        rarity,
        cardType,
        imageUrl,
        marketPrice,
        attributes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(Insertable<Card> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('set_id')) {
      context.handle(
          _setIdMeta, setId.isAcceptableOrUnknown(data['set_id']!, _setIdMeta));
    } else if (isInserting) {
      context.missing(_setIdMeta);
    }
    if (data.containsKey('game_id')) {
      context.handle(_gameIdMeta,
          gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta));
    } else if (isInserting) {
      context.missing(_gameIdMeta);
    }
    if (data.containsKey('number')) {
      context.handle(_numberMeta,
          number.isAcceptableOrUnknown(data['number']!, _numberMeta));
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('rarity')) {
      context.handle(_rarityMeta,
          rarity.isAcceptableOrUnknown(data['rarity']!, _rarityMeta));
    }
    if (data.containsKey('card_type')) {
      context.handle(_cardTypeMeta,
          cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta));
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta,
          imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    }
    if (data.containsKey('market_price')) {
      context.handle(
          _marketPriceMeta,
          marketPrice.isAcceptableOrUnknown(
              data['market_price']!, _marketPriceMeta));
    }
    if (data.containsKey('attributes')) {
      context.handle(
          _attributesMeta,
          attributes.isAcceptableOrUnknown(
              data['attributes']!, _attributesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Card map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Card(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      setId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}set_id'])!,
      gameId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}game_id'])!,
      number: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}number'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      rarity: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rarity']),
      cardType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_type']),
      imageUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_url']),
      marketPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}market_price']),
      attributes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}attributes']),
    );
  }

  @override
  $CardsTable createAlias(String alias) {
    return $CardsTable(attachedDatabase, alias);
  }
}

class Card extends DataClass implements Insertable<Card> {
  final String id;
  final String setId;
  final String gameId;
  final String number;
  final String name;
  final String? rarity;
  final String? cardType;
  final String? imageUrl;
  final double? marketPrice;
  final String? attributes;
  const Card(
      {required this.id,
      required this.setId,
      required this.gameId,
      required this.number,
      required this.name,
      this.rarity,
      this.cardType,
      this.imageUrl,
      this.marketPrice,
      this.attributes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['set_id'] = Variable<String>(setId);
    map['game_id'] = Variable<String>(gameId);
    map['number'] = Variable<String>(number);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || rarity != null) {
      map['rarity'] = Variable<String>(rarity);
    }
    if (!nullToAbsent || cardType != null) {
      map['card_type'] = Variable<String>(cardType);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || marketPrice != null) {
      map['market_price'] = Variable<double>(marketPrice);
    }
    if (!nullToAbsent || attributes != null) {
      map['attributes'] = Variable<String>(attributes);
    }
    return map;
  }

  CardsCompanion toCompanion(bool nullToAbsent) {
    return CardsCompanion(
      id: Value(id),
      setId: Value(setId),
      gameId: Value(gameId),
      number: Value(number),
      name: Value(name),
      rarity:
          rarity == null && nullToAbsent ? const Value.absent() : Value(rarity),
      cardType: cardType == null && nullToAbsent
          ? const Value.absent()
          : Value(cardType),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      marketPrice: marketPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(marketPrice),
      attributes: attributes == null && nullToAbsent
          ? const Value.absent()
          : Value(attributes),
    );
  }

  factory Card.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Card(
      id: serializer.fromJson<String>(json['id']),
      setId: serializer.fromJson<String>(json['setId']),
      gameId: serializer.fromJson<String>(json['gameId']),
      number: serializer.fromJson<String>(json['number']),
      name: serializer.fromJson<String>(json['name']),
      rarity: serializer.fromJson<String?>(json['rarity']),
      cardType: serializer.fromJson<String?>(json['cardType']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      marketPrice: serializer.fromJson<double?>(json['marketPrice']),
      attributes: serializer.fromJson<String?>(json['attributes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'setId': serializer.toJson<String>(setId),
      'gameId': serializer.toJson<String>(gameId),
      'number': serializer.toJson<String>(number),
      'name': serializer.toJson<String>(name),
      'rarity': serializer.toJson<String?>(rarity),
      'cardType': serializer.toJson<String?>(cardType),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'marketPrice': serializer.toJson<double?>(marketPrice),
      'attributes': serializer.toJson<String?>(attributes),
    };
  }

  Card copyWith(
          {String? id,
          String? setId,
          String? gameId,
          String? number,
          String? name,
          Value<String?> rarity = const Value.absent(),
          Value<String?> cardType = const Value.absent(),
          Value<String?> imageUrl = const Value.absent(),
          Value<double?> marketPrice = const Value.absent(),
          Value<String?> attributes = const Value.absent()}) =>
      Card(
        id: id ?? this.id,
        setId: setId ?? this.setId,
        gameId: gameId ?? this.gameId,
        number: number ?? this.number,
        name: name ?? this.name,
        rarity: rarity.present ? rarity.value : this.rarity,
        cardType: cardType.present ? cardType.value : this.cardType,
        imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
        marketPrice: marketPrice.present ? marketPrice.value : this.marketPrice,
        attributes: attributes.present ? attributes.value : this.attributes,
      );
  Card copyWithCompanion(CardsCompanion data) {
    return Card(
      id: data.id.present ? data.id.value : this.id,
      setId: data.setId.present ? data.setId.value : this.setId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      number: data.number.present ? data.number.value : this.number,
      name: data.name.present ? data.name.value : this.name,
      rarity: data.rarity.present ? data.rarity.value : this.rarity,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      marketPrice:
          data.marketPrice.present ? data.marketPrice.value : this.marketPrice,
      attributes:
          data.attributes.present ? data.attributes.value : this.attributes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Card(')
          ..write('id: $id, ')
          ..write('setId: $setId, ')
          ..write('gameId: $gameId, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('rarity: $rarity, ')
          ..write('cardType: $cardType, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('marketPrice: $marketPrice, ')
          ..write('attributes: $attributes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, setId, gameId, number, name, rarity,
      cardType, imageUrl, marketPrice, attributes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Card &&
          other.id == this.id &&
          other.setId == this.setId &&
          other.gameId == this.gameId &&
          other.number == this.number &&
          other.name == this.name &&
          other.rarity == this.rarity &&
          other.cardType == this.cardType &&
          other.imageUrl == this.imageUrl &&
          other.marketPrice == this.marketPrice &&
          other.attributes == this.attributes);
}

class CardsCompanion extends UpdateCompanion<Card> {
  final Value<String> id;
  final Value<String> setId;
  final Value<String> gameId;
  final Value<String> number;
  final Value<String> name;
  final Value<String?> rarity;
  final Value<String?> cardType;
  final Value<String?> imageUrl;
  final Value<double?> marketPrice;
  final Value<String?> attributes;
  final Value<int> rowid;
  const CardsCompanion({
    this.id = const Value.absent(),
    this.setId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.number = const Value.absent(),
    this.name = const Value.absent(),
    this.rarity = const Value.absent(),
    this.cardType = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.marketPrice = const Value.absent(),
    this.attributes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardsCompanion.insert({
    required String id,
    required String setId,
    required String gameId,
    required String number,
    required String name,
    this.rarity = const Value.absent(),
    this.cardType = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.marketPrice = const Value.absent(),
    this.attributes = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        setId = Value(setId),
        gameId = Value(gameId),
        number = Value(number),
        name = Value(name);
  static Insertable<Card> custom({
    Expression<String>? id,
    Expression<String>? setId,
    Expression<String>? gameId,
    Expression<String>? number,
    Expression<String>? name,
    Expression<String>? rarity,
    Expression<String>? cardType,
    Expression<String>? imageUrl,
    Expression<double>? marketPrice,
    Expression<String>? attributes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (setId != null) 'set_id': setId,
      if (gameId != null) 'game_id': gameId,
      if (number != null) 'number': number,
      if (name != null) 'name': name,
      if (rarity != null) 'rarity': rarity,
      if (cardType != null) 'card_type': cardType,
      if (imageUrl != null) 'image_url': imageUrl,
      if (marketPrice != null) 'market_price': marketPrice,
      if (attributes != null) 'attributes': attributes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardsCompanion copyWith(
      {Value<String>? id,
      Value<String>? setId,
      Value<String>? gameId,
      Value<String>? number,
      Value<String>? name,
      Value<String?>? rarity,
      Value<String?>? cardType,
      Value<String?>? imageUrl,
      Value<double?>? marketPrice,
      Value<String?>? attributes,
      Value<int>? rowid}) {
    return CardsCompanion(
      id: id ?? this.id,
      setId: setId ?? this.setId,
      gameId: gameId ?? this.gameId,
      number: number ?? this.number,
      name: name ?? this.name,
      rarity: rarity ?? this.rarity,
      cardType: cardType ?? this.cardType,
      imageUrl: imageUrl ?? this.imageUrl,
      marketPrice: marketPrice ?? this.marketPrice,
      attributes: attributes ?? this.attributes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (setId.present) {
      map['set_id'] = Variable<String>(setId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rarity.present) {
      map['rarity'] = Variable<String>(rarity.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (marketPrice.present) {
      map['market_price'] = Variable<double>(marketPrice.value);
    }
    if (attributes.present) {
      map['attributes'] = Variable<String>(attributes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsCompanion(')
          ..write('id: $id, ')
          ..write('setId: $setId, ')
          ..write('gameId: $gameId, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('rarity: $rarity, ')
          ..write('cardType: $cardType, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('marketPrice: $marketPrice, ')
          ..write('attributes: $attributes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CollectionItemsTable extends CollectionItems
    with TableInfo<$CollectionItemsTable, CollectionItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CollectionItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now().microsecondsSinceEpoch.toString());
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
      'game_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _conditionMeta =
      const VerificationMeta('condition');
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
      'condition', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('near-mint'));
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
      'grade', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _purchasePriceMeta =
      const VerificationMeta('purchasePrice');
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
      'purchase_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _purchaseDateMeta =
      const VerificationMeta('purchaseDate');
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
      'purchase_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isFoilMeta = const VerificationMeta('isFoil');
  @override
  late final GeneratedColumn<bool> isFoil = GeneratedColumn<bool>(
      'is_foil', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_foil" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customNameMeta =
      const VerificationMeta('customName');
  @override
  late final GeneratedColumn<String> customName = GeneratedColumn<String>(
      'custom_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customGroupMeta =
      const VerificationMeta('customGroup');
  @override
  late final GeneratedColumn<String> customGroup = GeneratedColumn<String>(
      'custom_group', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customMemberMeta =
      const VerificationMeta('customMember');
  @override
  late final GeneratedColumn<String> customMember = GeneratedColumn<String>(
      'custom_member', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imagePathMeta =
      const VerificationMeta('imagePath');
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
      'image_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        cardId,
        gameId,
        quantity,
        condition,
        grade,
        purchasePrice,
        purchaseDate,
        isFoil,
        notes,
        customName,
        customGroup,
        customMember,
        imagePath,
        syncStatus,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collection_items';
  @override
  VerificationContext validateIntegrity(Insertable<CollectionItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    }
    if (data.containsKey('game_id')) {
      context.handle(_gameIdMeta,
          gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta));
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    }
    if (data.containsKey('condition')) {
      context.handle(_conditionMeta,
          condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta));
    }
    if (data.containsKey('grade')) {
      context.handle(
          _gradeMeta, grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta));
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
          _purchasePriceMeta,
          purchasePrice.isAcceptableOrUnknown(
              data['purchase_price']!, _purchasePriceMeta));
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
          _purchaseDateMeta,
          purchaseDate.isAcceptableOrUnknown(
              data['purchase_date']!, _purchaseDateMeta));
    }
    if (data.containsKey('is_foil')) {
      context.handle(_isFoilMeta,
          isFoil.isAcceptableOrUnknown(data['is_foil']!, _isFoilMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('custom_name')) {
      context.handle(
          _customNameMeta,
          customName.isAcceptableOrUnknown(
              data['custom_name']!, _customNameMeta));
    }
    if (data.containsKey('custom_group')) {
      context.handle(
          _customGroupMeta,
          customGroup.isAcceptableOrUnknown(
              data['custom_group']!, _customGroupMeta));
    }
    if (data.containsKey('custom_member')) {
      context.handle(
          _customMemberMeta,
          customMember.isAcceptableOrUnknown(
              data['custom_member']!, _customMemberMeta));
    }
    if (data.containsKey('image_path')) {
      context.handle(_imagePathMeta,
          imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CollectionItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CollectionItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id']),
      gameId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}game_id']),
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      condition: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}condition'])!,
      grade: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}grade']),
      purchasePrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}purchase_price']),
      purchaseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}purchase_date']),
      isFoil: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_foil'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      customName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}custom_name']),
      customGroup: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}custom_group']),
      customMember: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}custom_member']),
      imagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_path']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CollectionItemsTable createAlias(String alias) {
    return $CollectionItemsTable(attachedDatabase, alias);
  }
}

class CollectionItem extends DataClass implements Insertable<CollectionItem> {
  final String id;
  final String? cardId;
  final String? gameId;
  final int quantity;
  final String condition;
  final String? grade;
  final double? purchasePrice;
  final String? purchaseDate;
  final bool isFoil;
  final String? notes;
  final String? customName;
  final String? customGroup;
  final String? customMember;
  final String? imagePath;
  final String syncStatus;
  final DateTime updatedAt;
  const CollectionItem(
      {required this.id,
      this.cardId,
      this.gameId,
      required this.quantity,
      required this.condition,
      this.grade,
      this.purchasePrice,
      this.purchaseDate,
      required this.isFoil,
      this.notes,
      this.customName,
      this.customGroup,
      this.customMember,
      this.imagePath,
      required this.syncStatus,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || cardId != null) {
      map['card_id'] = Variable<String>(cardId);
    }
    if (!nullToAbsent || gameId != null) {
      map['game_id'] = Variable<String>(gameId);
    }
    map['quantity'] = Variable<int>(quantity);
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || grade != null) {
      map['grade'] = Variable<String>(grade);
    }
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<double>(purchasePrice);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<String>(purchaseDate);
    }
    map['is_foil'] = Variable<bool>(isFoil);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || customName != null) {
      map['custom_name'] = Variable<String>(customName);
    }
    if (!nullToAbsent || customGroup != null) {
      map['custom_group'] = Variable<String>(customGroup);
    }
    if (!nullToAbsent || customMember != null) {
      map['custom_member'] = Variable<String>(customMember);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CollectionItemsCompanion toCompanion(bool nullToAbsent) {
    return CollectionItemsCompanion(
      id: Value(id),
      cardId:
          cardId == null && nullToAbsent ? const Value.absent() : Value(cardId),
      gameId:
          gameId == null && nullToAbsent ? const Value.absent() : Value(gameId),
      quantity: Value(quantity),
      condition: Value(condition),
      grade:
          grade == null && nullToAbsent ? const Value.absent() : Value(grade),
      purchasePrice: purchasePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePrice),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      isFoil: Value(isFoil),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      customName: customName == null && nullToAbsent
          ? const Value.absent()
          : Value(customName),
      customGroup: customGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(customGroup),
      customMember: customMember == null && nullToAbsent
          ? const Value.absent()
          : Value(customMember),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      syncStatus: Value(syncStatus),
      updatedAt: Value(updatedAt),
    );
  }

  factory CollectionItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CollectionItem(
      id: serializer.fromJson<String>(json['id']),
      cardId: serializer.fromJson<String?>(json['cardId']),
      gameId: serializer.fromJson<String?>(json['gameId']),
      quantity: serializer.fromJson<int>(json['quantity']),
      condition: serializer.fromJson<String>(json['condition']),
      grade: serializer.fromJson<String?>(json['grade']),
      purchasePrice: serializer.fromJson<double?>(json['purchasePrice']),
      purchaseDate: serializer.fromJson<String?>(json['purchaseDate']),
      isFoil: serializer.fromJson<bool>(json['isFoil']),
      notes: serializer.fromJson<String?>(json['notes']),
      customName: serializer.fromJson<String?>(json['customName']),
      customGroup: serializer.fromJson<String?>(json['customGroup']),
      customMember: serializer.fromJson<String?>(json['customMember']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cardId': serializer.toJson<String?>(cardId),
      'gameId': serializer.toJson<String?>(gameId),
      'quantity': serializer.toJson<int>(quantity),
      'condition': serializer.toJson<String>(condition),
      'grade': serializer.toJson<String?>(grade),
      'purchasePrice': serializer.toJson<double?>(purchasePrice),
      'purchaseDate': serializer.toJson<String?>(purchaseDate),
      'isFoil': serializer.toJson<bool>(isFoil),
      'notes': serializer.toJson<String?>(notes),
      'customName': serializer.toJson<String?>(customName),
      'customGroup': serializer.toJson<String?>(customGroup),
      'customMember': serializer.toJson<String?>(customMember),
      'imagePath': serializer.toJson<String?>(imagePath),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CollectionItem copyWith(
          {String? id,
          Value<String?> cardId = const Value.absent(),
          Value<String?> gameId = const Value.absent(),
          int? quantity,
          String? condition,
          Value<String?> grade = const Value.absent(),
          Value<double?> purchasePrice = const Value.absent(),
          Value<String?> purchaseDate = const Value.absent(),
          bool? isFoil,
          Value<String?> notes = const Value.absent(),
          Value<String?> customName = const Value.absent(),
          Value<String?> customGroup = const Value.absent(),
          Value<String?> customMember = const Value.absent(),
          Value<String?> imagePath = const Value.absent(),
          String? syncStatus,
          DateTime? updatedAt}) =>
      CollectionItem(
        id: id ?? this.id,
        cardId: cardId.present ? cardId.value : this.cardId,
        gameId: gameId.present ? gameId.value : this.gameId,
        quantity: quantity ?? this.quantity,
        condition: condition ?? this.condition,
        grade: grade.present ? grade.value : this.grade,
        purchasePrice:
            purchasePrice.present ? purchasePrice.value : this.purchasePrice,
        purchaseDate:
            purchaseDate.present ? purchaseDate.value : this.purchaseDate,
        isFoil: isFoil ?? this.isFoil,
        notes: notes.present ? notes.value : this.notes,
        customName: customName.present ? customName.value : this.customName,
        customGroup: customGroup.present ? customGroup.value : this.customGroup,
        customMember:
            customMember.present ? customMember.value : this.customMember,
        imagePath: imagePath.present ? imagePath.value : this.imagePath,
        syncStatus: syncStatus ?? this.syncStatus,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CollectionItem copyWithCompanion(CollectionItemsCompanion data) {
    return CollectionItem(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      condition: data.condition.present ? data.condition.value : this.condition,
      grade: data.grade.present ? data.grade.value : this.grade,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      isFoil: data.isFoil.present ? data.isFoil.value : this.isFoil,
      notes: data.notes.present ? data.notes.value : this.notes,
      customName:
          data.customName.present ? data.customName.value : this.customName,
      customGroup:
          data.customGroup.present ? data.customGroup.value : this.customGroup,
      customMember: data.customMember.present
          ? data.customMember.value
          : this.customMember,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CollectionItem(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('gameId: $gameId, ')
          ..write('quantity: $quantity, ')
          ..write('condition: $condition, ')
          ..write('grade: $grade, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('isFoil: $isFoil, ')
          ..write('notes: $notes, ')
          ..write('customName: $customName, ')
          ..write('customGroup: $customGroup, ')
          ..write('customMember: $customMember, ')
          ..write('imagePath: $imagePath, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      cardId,
      gameId,
      quantity,
      condition,
      grade,
      purchasePrice,
      purchaseDate,
      isFoil,
      notes,
      customName,
      customGroup,
      customMember,
      imagePath,
      syncStatus,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CollectionItem &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.gameId == this.gameId &&
          other.quantity == this.quantity &&
          other.condition == this.condition &&
          other.grade == this.grade &&
          other.purchasePrice == this.purchasePrice &&
          other.purchaseDate == this.purchaseDate &&
          other.isFoil == this.isFoil &&
          other.notes == this.notes &&
          other.customName == this.customName &&
          other.customGroup == this.customGroup &&
          other.customMember == this.customMember &&
          other.imagePath == this.imagePath &&
          other.syncStatus == this.syncStatus &&
          other.updatedAt == this.updatedAt);
}

class CollectionItemsCompanion extends UpdateCompanion<CollectionItem> {
  final Value<String> id;
  final Value<String?> cardId;
  final Value<String?> gameId;
  final Value<int> quantity;
  final Value<String> condition;
  final Value<String?> grade;
  final Value<double?> purchasePrice;
  final Value<String?> purchaseDate;
  final Value<bool> isFoil;
  final Value<String?> notes;
  final Value<String?> customName;
  final Value<String?> customGroup;
  final Value<String?> customMember;
  final Value<String?> imagePath;
  final Value<String> syncStatus;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CollectionItemsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.condition = const Value.absent(),
    this.grade = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.isFoil = const Value.absent(),
    this.notes = const Value.absent(),
    this.customName = const Value.absent(),
    this.customGroup = const Value.absent(),
    this.customMember = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CollectionItemsCompanion.insert({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.condition = const Value.absent(),
    this.grade = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.isFoil = const Value.absent(),
    this.notes = const Value.absent(),
    this.customName = const Value.absent(),
    this.customGroup = const Value.absent(),
    this.customMember = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : updatedAt = Value(updatedAt);
  static Insertable<CollectionItem> custom({
    Expression<String>? id,
    Expression<String>? cardId,
    Expression<String>? gameId,
    Expression<int>? quantity,
    Expression<String>? condition,
    Expression<String>? grade,
    Expression<double>? purchasePrice,
    Expression<String>? purchaseDate,
    Expression<bool>? isFoil,
    Expression<String>? notes,
    Expression<String>? customName,
    Expression<String>? customGroup,
    Expression<String>? customMember,
    Expression<String>? imagePath,
    Expression<String>? syncStatus,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (gameId != null) 'game_id': gameId,
      if (quantity != null) 'quantity': quantity,
      if (condition != null) 'condition': condition,
      if (grade != null) 'grade': grade,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (isFoil != null) 'is_foil': isFoil,
      if (notes != null) 'notes': notes,
      if (customName != null) 'custom_name': customName,
      if (customGroup != null) 'custom_group': customGroup,
      if (customMember != null) 'custom_member': customMember,
      if (imagePath != null) 'image_path': imagePath,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CollectionItemsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? cardId,
      Value<String?>? gameId,
      Value<int>? quantity,
      Value<String>? condition,
      Value<String?>? grade,
      Value<double?>? purchasePrice,
      Value<String?>? purchaseDate,
      Value<bool>? isFoil,
      Value<String?>? notes,
      Value<String?>? customName,
      Value<String?>? customGroup,
      Value<String?>? customMember,
      Value<String?>? imagePath,
      Value<String>? syncStatus,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CollectionItemsCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      gameId: gameId ?? this.gameId,
      quantity: quantity ?? this.quantity,
      condition: condition ?? this.condition,
      grade: grade ?? this.grade,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      isFoil: isFoil ?? this.isFoil,
      notes: notes ?? this.notes,
      customName: customName ?? this.customName,
      customGroup: customGroup ?? this.customGroup,
      customMember: customMember ?? this.customMember,
      imagePath: imagePath ?? this.imagePath,
      syncStatus: syncStatus ?? this.syncStatus,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (isFoil.present) {
      map['is_foil'] = Variable<bool>(isFoil.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (customName.present) {
      map['custom_name'] = Variable<String>(customName.value);
    }
    if (customGroup.present) {
      map['custom_group'] = Variable<String>(customGroup.value);
    }
    if (customMember.present) {
      map['custom_member'] = Variable<String>(customMember.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionItemsCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('gameId: $gameId, ')
          ..write('quantity: $quantity, ')
          ..write('condition: $condition, ')
          ..write('grade: $grade, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('isFoil: $isFoil, ')
          ..write('notes: $notes, ')
          ..write('customName: $customName, ')
          ..write('customGroup: $customGroup, ')
          ..write('customMember: $customMember, ')
          ..write('imagePath: $imagePath, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WishlistItemsTable extends WishlistItems
    with TableInfo<$WishlistItemsTable, WishlistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WishlistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now().microsecondsSinceEpoch.toString());
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
      'game_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _targetPriceMeta =
      const VerificationMeta('targetPrice');
  @override
  late final GeneratedColumn<double> targetPrice = GeneratedColumn<double>(
      'target_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
      'priority', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        cardId,
        gameId,
        targetPrice,
        priority,
        quantity,
        notes,
        syncStatus,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wishlist_items';
  @override
  VerificationContext validateIntegrity(Insertable<WishlistItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    }
    if (data.containsKey('game_id')) {
      context.handle(_gameIdMeta,
          gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta));
    }
    if (data.containsKey('target_price')) {
      context.handle(
          _targetPriceMeta,
          targetPrice.isAcceptableOrUnknown(
              data['target_price']!, _targetPriceMeta));
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WishlistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WishlistItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id']),
      gameId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}game_id']),
      targetPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}target_price']),
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}priority'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WishlistItemsTable createAlias(String alias) {
    return $WishlistItemsTable(attachedDatabase, alias);
  }
}

class WishlistItem extends DataClass implements Insertable<WishlistItem> {
  final String id;
  final String? cardId;
  final String? gameId;
  final double? targetPrice;
  final int priority;
  final int quantity;
  final String? notes;
  final String syncStatus;
  final DateTime updatedAt;
  const WishlistItem(
      {required this.id,
      this.cardId,
      this.gameId,
      this.targetPrice,
      required this.priority,
      required this.quantity,
      this.notes,
      required this.syncStatus,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || cardId != null) {
      map['card_id'] = Variable<String>(cardId);
    }
    if (!nullToAbsent || gameId != null) {
      map['game_id'] = Variable<String>(gameId);
    }
    if (!nullToAbsent || targetPrice != null) {
      map['target_price'] = Variable<double>(targetPrice);
    }
    map['priority'] = Variable<int>(priority);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WishlistItemsCompanion toCompanion(bool nullToAbsent) {
    return WishlistItemsCompanion(
      id: Value(id),
      cardId:
          cardId == null && nullToAbsent ? const Value.absent() : Value(cardId),
      gameId:
          gameId == null && nullToAbsent ? const Value.absent() : Value(gameId),
      targetPrice: targetPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPrice),
      priority: Value(priority),
      quantity: Value(quantity),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      syncStatus: Value(syncStatus),
      updatedAt: Value(updatedAt),
    );
  }

  factory WishlistItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WishlistItem(
      id: serializer.fromJson<String>(json['id']),
      cardId: serializer.fromJson<String?>(json['cardId']),
      gameId: serializer.fromJson<String?>(json['gameId']),
      targetPrice: serializer.fromJson<double?>(json['targetPrice']),
      priority: serializer.fromJson<int>(json['priority']),
      quantity: serializer.fromJson<int>(json['quantity']),
      notes: serializer.fromJson<String?>(json['notes']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cardId': serializer.toJson<String?>(cardId),
      'gameId': serializer.toJson<String?>(gameId),
      'targetPrice': serializer.toJson<double?>(targetPrice),
      'priority': serializer.toJson<int>(priority),
      'quantity': serializer.toJson<int>(quantity),
      'notes': serializer.toJson<String?>(notes),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WishlistItem copyWith(
          {String? id,
          Value<String?> cardId = const Value.absent(),
          Value<String?> gameId = const Value.absent(),
          Value<double?> targetPrice = const Value.absent(),
          int? priority,
          int? quantity,
          Value<String?> notes = const Value.absent(),
          String? syncStatus,
          DateTime? updatedAt}) =>
      WishlistItem(
        id: id ?? this.id,
        cardId: cardId.present ? cardId.value : this.cardId,
        gameId: gameId.present ? gameId.value : this.gameId,
        targetPrice: targetPrice.present ? targetPrice.value : this.targetPrice,
        priority: priority ?? this.priority,
        quantity: quantity ?? this.quantity,
        notes: notes.present ? notes.value : this.notes,
        syncStatus: syncStatus ?? this.syncStatus,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WishlistItem copyWithCompanion(WishlistItemsCompanion data) {
    return WishlistItem(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      targetPrice:
          data.targetPrice.present ? data.targetPrice.value : this.targetPrice,
      priority: data.priority.present ? data.priority.value : this.priority,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      notes: data.notes.present ? data.notes.value : this.notes,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItem(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('gameId: $gameId, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('priority: $priority, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cardId, gameId, targetPrice, priority,
      quantity, notes, syncStatus, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WishlistItem &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.gameId == this.gameId &&
          other.targetPrice == this.targetPrice &&
          other.priority == this.priority &&
          other.quantity == this.quantity &&
          other.notes == this.notes &&
          other.syncStatus == this.syncStatus &&
          other.updatedAt == this.updatedAt);
}

class WishlistItemsCompanion extends UpdateCompanion<WishlistItem> {
  final Value<String> id;
  final Value<String?> cardId;
  final Value<String?> gameId;
  final Value<double?> targetPrice;
  final Value<int> priority;
  final Value<int> quantity;
  final Value<String?> notes;
  final Value<String> syncStatus;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WishlistItemsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.targetPrice = const Value.absent(),
    this.priority = const Value.absent(),
    this.quantity = const Value.absent(),
    this.notes = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WishlistItemsCompanion.insert({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.targetPrice = const Value.absent(),
    this.priority = const Value.absent(),
    this.quantity = const Value.absent(),
    this.notes = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : updatedAt = Value(updatedAt);
  static Insertable<WishlistItem> custom({
    Expression<String>? id,
    Expression<String>? cardId,
    Expression<String>? gameId,
    Expression<double>? targetPrice,
    Expression<int>? priority,
    Expression<int>? quantity,
    Expression<String>? notes,
    Expression<String>? syncStatus,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (gameId != null) 'game_id': gameId,
      if (targetPrice != null) 'target_price': targetPrice,
      if (priority != null) 'priority': priority,
      if (quantity != null) 'quantity': quantity,
      if (notes != null) 'notes': notes,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WishlistItemsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? cardId,
      Value<String?>? gameId,
      Value<double?>? targetPrice,
      Value<int>? priority,
      Value<int>? quantity,
      Value<String?>? notes,
      Value<String>? syncStatus,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return WishlistItemsCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      gameId: gameId ?? this.gameId,
      targetPrice: targetPrice ?? this.targetPrice,
      priority: priority ?? this.priority,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
      syncStatus: syncStatus ?? this.syncStatus,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (targetPrice.present) {
      map['target_price'] = Variable<double>(targetPrice.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItemsCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('gameId: $gameId, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('priority: $priority, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CardsTable cards = $CardsTable(this);
  late final $CollectionItemsTable collectionItems =
      $CollectionItemsTable(this);
  late final $WishlistItemsTable wishlistItems = $WishlistItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [cards, collectionItems, wishlistItems];
}

typedef $$CardsTableCreateCompanionBuilder = CardsCompanion Function({
  required String id,
  required String setId,
  required String gameId,
  required String number,
  required String name,
  Value<String?> rarity,
  Value<String?> cardType,
  Value<String?> imageUrl,
  Value<double?> marketPrice,
  Value<String?> attributes,
  Value<int> rowid,
});
typedef $$CardsTableUpdateCompanionBuilder = CardsCompanion Function({
  Value<String> id,
  Value<String> setId,
  Value<String> gameId,
  Value<String> number,
  Value<String> name,
  Value<String?> rarity,
  Value<String?> cardType,
  Value<String?> imageUrl,
  Value<double?> marketPrice,
  Value<String?> attributes,
  Value<int> rowid,
});

class $$CardsTableFilterComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get setId => $composableBuilder(
      column: $table.setId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get number => $composableBuilder(
      column: $table.number, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rarity => $composableBuilder(
      column: $table.rarity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardType => $composableBuilder(
      column: $table.cardType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get marketPrice => $composableBuilder(
      column: $table.marketPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get attributes => $composableBuilder(
      column: $table.attributes, builder: (column) => ColumnFilters(column));
}

class $$CardsTableOrderingComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get setId => $composableBuilder(
      column: $table.setId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get number => $composableBuilder(
      column: $table.number, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rarity => $composableBuilder(
      column: $table.rarity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardType => $composableBuilder(
      column: $table.cardType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get marketPrice => $composableBuilder(
      column: $table.marketPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get attributes => $composableBuilder(
      column: $table.attributes, builder: (column) => ColumnOrderings(column));
}

class $$CardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get setId =>
      $composableBuilder(column: $table.setId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get rarity =>
      $composableBuilder(column: $table.rarity, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<double> get marketPrice => $composableBuilder(
      column: $table.marketPrice, builder: (column) => column);

  GeneratedColumn<String> get attributes => $composableBuilder(
      column: $table.attributes, builder: (column) => column);
}

class $$CardsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CardsTable,
    Card,
    $$CardsTableFilterComposer,
    $$CardsTableOrderingComposer,
    $$CardsTableAnnotationComposer,
    $$CardsTableCreateCompanionBuilder,
    $$CardsTableUpdateCompanionBuilder,
    (Card, BaseReferences<_$AppDatabase, $CardsTable, Card>),
    Card,
    PrefetchHooks Function()> {
  $$CardsTableTableManager(_$AppDatabase db, $CardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> setId = const Value.absent(),
            Value<String> gameId = const Value.absent(),
            Value<String> number = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> rarity = const Value.absent(),
            Value<String?> cardType = const Value.absent(),
            Value<String?> imageUrl = const Value.absent(),
            Value<double?> marketPrice = const Value.absent(),
            Value<String?> attributes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CardsCompanion(
            id: id,
            setId: setId,
            gameId: gameId,
            number: number,
            name: name,
            rarity: rarity,
            cardType: cardType,
            imageUrl: imageUrl,
            marketPrice: marketPrice,
            attributes: attributes,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String setId,
            required String gameId,
            required String number,
            required String name,
            Value<String?> rarity = const Value.absent(),
            Value<String?> cardType = const Value.absent(),
            Value<String?> imageUrl = const Value.absent(),
            Value<double?> marketPrice = const Value.absent(),
            Value<String?> attributes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CardsCompanion.insert(
            id: id,
            setId: setId,
            gameId: gameId,
            number: number,
            name: name,
            rarity: rarity,
            cardType: cardType,
            imageUrl: imageUrl,
            marketPrice: marketPrice,
            attributes: attributes,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CardsTable, Card>(table),
                    BaseReferences<_$AppDatabase, $CardsTable, Card>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CardsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CardsTable,
    Card,
    $$CardsTableFilterComposer,
    $$CardsTableOrderingComposer,
    $$CardsTableAnnotationComposer,
    $$CardsTableCreateCompanionBuilder,
    $$CardsTableUpdateCompanionBuilder,
    (Card, BaseReferences<_$AppDatabase, $CardsTable, Card>),
    Card,
    PrefetchHooks Function()>;
typedef $$CollectionItemsTableCreateCompanionBuilder = CollectionItemsCompanion
    Function({
  Value<String> id,
  Value<String?> cardId,
  Value<String?> gameId,
  Value<int> quantity,
  Value<String> condition,
  Value<String?> grade,
  Value<double?> purchasePrice,
  Value<String?> purchaseDate,
  Value<bool> isFoil,
  Value<String?> notes,
  Value<String?> customName,
  Value<String?> customGroup,
  Value<String?> customMember,
  Value<String?> imagePath,
  Value<String> syncStatus,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$CollectionItemsTableUpdateCompanionBuilder = CollectionItemsCompanion
    Function({
  Value<String> id,
  Value<String?> cardId,
  Value<String?> gameId,
  Value<int> quantity,
  Value<String> condition,
  Value<String?> grade,
  Value<double?> purchasePrice,
  Value<String?> purchaseDate,
  Value<bool> isFoil,
  Value<String?> notes,
  Value<String?> customName,
  Value<String?> customGroup,
  Value<String?> customMember,
  Value<String?> imagePath,
  Value<String> syncStatus,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CollectionItemsTableFilterComposer
    extends Composer<_$AppDatabase, $CollectionItemsTable> {
  $$CollectionItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get grade => $composableBuilder(
      column: $table.grade, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get purchasePrice => $composableBuilder(
      column: $table.purchasePrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purchaseDate => $composableBuilder(
      column: $table.purchaseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFoil => $composableBuilder(
      column: $table.isFoil, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customName => $composableBuilder(
      column: $table.customName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customGroup => $composableBuilder(
      column: $table.customGroup, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customMember => $composableBuilder(
      column: $table.customMember, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CollectionItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $CollectionItemsTable> {
  $$CollectionItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get grade => $composableBuilder(
      column: $table.grade, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
      column: $table.purchasePrice,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
      column: $table.purchaseDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFoil => $composableBuilder(
      column: $table.isFoil, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customName => $composableBuilder(
      column: $table.customName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customGroup => $composableBuilder(
      column: $table.customGroup, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customMember => $composableBuilder(
      column: $table.customMember,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CollectionItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CollectionItemsTable> {
  $$CollectionItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
      column: $table.purchasePrice, builder: (column) => column);

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
      column: $table.purchaseDate, builder: (column) => column);

  GeneratedColumn<bool> get isFoil =>
      $composableBuilder(column: $table.isFoil, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get customName => $composableBuilder(
      column: $table.customName, builder: (column) => column);

  GeneratedColumn<String> get customGroup => $composableBuilder(
      column: $table.customGroup, builder: (column) => column);

  GeneratedColumn<String> get customMember => $composableBuilder(
      column: $table.customMember, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CollectionItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CollectionItemsTable,
    CollectionItem,
    $$CollectionItemsTableFilterComposer,
    $$CollectionItemsTableOrderingComposer,
    $$CollectionItemsTableAnnotationComposer,
    $$CollectionItemsTableCreateCompanionBuilder,
    $$CollectionItemsTableUpdateCompanionBuilder,
    (
      CollectionItem,
      BaseReferences<_$AppDatabase, $CollectionItemsTable, CollectionItem>
    ),
    CollectionItem,
    PrefetchHooks Function()> {
  $$CollectionItemsTableTableManager(
      _$AppDatabase db, $CollectionItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CollectionItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CollectionItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CollectionItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> cardId = const Value.absent(),
            Value<String?> gameId = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<String> condition = const Value.absent(),
            Value<String?> grade = const Value.absent(),
            Value<double?> purchasePrice = const Value.absent(),
            Value<String?> purchaseDate = const Value.absent(),
            Value<bool> isFoil = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> customName = const Value.absent(),
            Value<String?> customGroup = const Value.absent(),
            Value<String?> customMember = const Value.absent(),
            Value<String?> imagePath = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CollectionItemsCompanion(
            id: id,
            cardId: cardId,
            gameId: gameId,
            quantity: quantity,
            condition: condition,
            grade: grade,
            purchasePrice: purchasePrice,
            purchaseDate: purchaseDate,
            isFoil: isFoil,
            notes: notes,
            customName: customName,
            customGroup: customGroup,
            customMember: customMember,
            imagePath: imagePath,
            syncStatus: syncStatus,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> cardId = const Value.absent(),
            Value<String?> gameId = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<String> condition = const Value.absent(),
            Value<String?> grade = const Value.absent(),
            Value<double?> purchasePrice = const Value.absent(),
            Value<String?> purchaseDate = const Value.absent(),
            Value<bool> isFoil = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> customName = const Value.absent(),
            Value<String?> customGroup = const Value.absent(),
            Value<String?> customMember = const Value.absent(),
            Value<String?> imagePath = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CollectionItemsCompanion.insert(
            id: id,
            cardId: cardId,
            gameId: gameId,
            quantity: quantity,
            condition: condition,
            grade: grade,
            purchasePrice: purchasePrice,
            purchaseDate: purchaseDate,
            isFoil: isFoil,
            notes: notes,
            customName: customName,
            customGroup: customGroup,
            customMember: customMember,
            imagePath: imagePath,
            syncStatus: syncStatus,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CollectionItemsTable, CollectionItem>(table),
                    BaseReferences<_$AppDatabase, $CollectionItemsTable,
                        CollectionItem>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CollectionItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CollectionItemsTable,
    CollectionItem,
    $$CollectionItemsTableFilterComposer,
    $$CollectionItemsTableOrderingComposer,
    $$CollectionItemsTableAnnotationComposer,
    $$CollectionItemsTableCreateCompanionBuilder,
    $$CollectionItemsTableUpdateCompanionBuilder,
    (
      CollectionItem,
      BaseReferences<_$AppDatabase, $CollectionItemsTable, CollectionItem>
    ),
    CollectionItem,
    PrefetchHooks Function()>;
typedef $$WishlistItemsTableCreateCompanionBuilder = WishlistItemsCompanion
    Function({
  Value<String> id,
  Value<String?> cardId,
  Value<String?> gameId,
  Value<double?> targetPrice,
  Value<int> priority,
  Value<int> quantity,
  Value<String?> notes,
  Value<String> syncStatus,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$WishlistItemsTableUpdateCompanionBuilder = WishlistItemsCompanion
    Function({
  Value<String> id,
  Value<String?> cardId,
  Value<String?> gameId,
  Value<double?> targetPrice,
  Value<int> priority,
  Value<int> quantity,
  Value<String?> notes,
  Value<String> syncStatus,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$WishlistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get targetPrice => $composableBuilder(
      column: $table.targetPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$WishlistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get targetPrice => $composableBuilder(
      column: $table.targetPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$WishlistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<double> get targetPrice => $composableBuilder(
      column: $table.targetPrice, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WishlistItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WishlistItemsTable,
    WishlistItem,
    $$WishlistItemsTableFilterComposer,
    $$WishlistItemsTableOrderingComposer,
    $$WishlistItemsTableAnnotationComposer,
    $$WishlistItemsTableCreateCompanionBuilder,
    $$WishlistItemsTableUpdateCompanionBuilder,
    (
      WishlistItem,
      BaseReferences<_$AppDatabase, $WishlistItemsTable, WishlistItem>
    ),
    WishlistItem,
    PrefetchHooks Function()> {
  $$WishlistItemsTableTableManager(_$AppDatabase db, $WishlistItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WishlistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WishlistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WishlistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> cardId = const Value.absent(),
            Value<String?> gameId = const Value.absent(),
            Value<double?> targetPrice = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WishlistItemsCompanion(
            id: id,
            cardId: cardId,
            gameId: gameId,
            targetPrice: targetPrice,
            priority: priority,
            quantity: quantity,
            notes: notes,
            syncStatus: syncStatus,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> cardId = const Value.absent(),
            Value<String?> gameId = const Value.absent(),
            Value<double?> targetPrice = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WishlistItemsCompanion.insert(
            id: id,
            cardId: cardId,
            gameId: gameId,
            targetPrice: targetPrice,
            priority: priority,
            quantity: quantity,
            notes: notes,
            syncStatus: syncStatus,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WishlistItemsTable, WishlistItem>(table),
                    BaseReferences<_$AppDatabase, $WishlistItemsTable,
                        WishlistItem>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WishlistItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WishlistItemsTable,
    WishlistItem,
    $$WishlistItemsTableFilterComposer,
    $$WishlistItemsTableOrderingComposer,
    $$WishlistItemsTableAnnotationComposer,
    $$WishlistItemsTableCreateCompanionBuilder,
    $$WishlistItemsTableUpdateCompanionBuilder,
    (
      WishlistItem,
      BaseReferences<_$AppDatabase, $WishlistItemsTable, WishlistItem>
    ),
    WishlistItem,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CardsTableTableManager get cards =>
      $$CardsTableTableManager(_db, _db.cards);
  $$CollectionItemsTableTableManager get collectionItems =>
      $$CollectionItemsTableTableManager(_db, _db.collectionItems);
  $$WishlistItemsTableTableManager get wishlistItems =>
      $$WishlistItemsTableTableManager(_db, _db.wishlistItems);
}
