import 'package:actividad_1_c2/feature/dashboard/presentation/widgets/atoms/custom_card.dart';
import 'package:flutter/material.dart';

enum FlexType { expanded, flexible }

class DataCard{
  final String title;
  final String content;
  final int flex;
  final FlexType typeFlex;

  const DataCard({
    required this.title,
    required this.content,
    required this.flex,
    this.typeFlex = FlexType.expanded,
  });
}

class CardsList extends StatelessWidget {
  final List<DataCard> cardsData = [
    DataCard(
      title: 'Card 1',
      content: 'This is the content of card 1.',
      flex: 5,
      typeFlex: FlexType.expanded,
    ),
    DataCard(
      title: 'Card 2',
      content: 'This is the content of card 2.',
      flex: 3,
      typeFlex: FlexType.expanded,
    ),
    DataCard(
      title: 'Card 3',
      content: 'This is the content of card 3.',
      flex: 2,
      typeFlex: FlexType.flexible,
    ),
  ];

  CardsList({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade200, Colors.purple.shade200],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: 
            List.generate(cardsData.length, (index) {
              final card = cardsData[index];

              if(card.typeFlex == FlexType.expanded){
                return Expanded(
                  flex: card.flex,
                  child: CustomCard(
                    title: card.title,
                    content: card.content,
                  ),
                );
              } else {
                return Flexible(
                  flex: card.flex,
                  child: CustomCard(
                    title: card.title,
                    content: card.content,
                  ),
                );
              }
            })
          ,
        ),
      );
  }
}
