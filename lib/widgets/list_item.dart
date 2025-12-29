import 'dart:async';

import 'package:api_crude/models/product.dart';
import 'package:api_crude/screens/item_details.dart';
import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

class ListItem extends StatefulWidget {
  const ListItem({super.key, required this.product});
  final Product product;

  @override
  State<ListItem> createState() => _ListItemState();
}

class _ListItemState extends State<ListItem> with SingleTickerProviderStateMixin{

  late AnimationController _controllerSlide;
  late Animation<double> _scale;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

        _controllerSlide = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _scale = Tween(begin: 1.0, end: 10.0).animate(CurvedAnimation(parent: _controllerSlide, curve: Curves.easeInOut));
  
    _controllerSlide.addListener(() {
      if(_controllerSlide.isCompleted){
     
        Navigator.of(context).push(PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
            ItemDetails(product: widget.product ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final op = Tween<double>(begin: 0, end:1).animate(CurvedAnimation(parent: _controllerSlide, curve: Curves.easeInOut));
              return AnimatedOpacity(opacity: op.value, duration: Duration(milliseconds: 1000), child: child,);
            },
        ));

        Timer(Duration(milliseconds: 500), (){
        _controllerSlide.reset();
        });
      }
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: InkWell(
        onTap: () { _controllerSlide.forward();},
        
        child: Card(
          margin: EdgeInsets.all(4.0),
          child: ListTile(
            leading: ScaleTransition(
              scale: _scale,
              child: FadeInImage.memoryNetwork(
                // Or FadeInImage.memoryAsset if you're loading from assets
                placeholder:
                    kTransparentImage, // Use kTransparentImage as the placeholder
                image: widget.product.image, // Your actual image data
                fit: BoxFit.cover, // Adjust as needed
                imageErrorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.error,
                  ); // Display an error icon if image fails to load
                },
              ),
            ),
            title: Text(
              widget.product.title.split(' ').take(3).join(' '),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            mouseCursor: SystemMouseCursors.click,
            subtitle: Text(
              widget.product.category,
              style: TextStyle(fontSize: 16, color: Colors.grey[500]),
            ),
            trailing: Text(
              '${widget.product.price.toString()} E.P.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
