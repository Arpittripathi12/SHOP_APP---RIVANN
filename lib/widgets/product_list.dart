import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:shop_app/global_variables.dart';
import 'package:shop_app/widgets/product_card.dart';
import 'package:shop_app/pages/product_details_page.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
   final List<String> filters=const[
    'All','Addidas','Nike','Bata'
  ];
    late String selectedFilter;
  @override
  void initState(){
    super.initState();
    selectedFilter=filters[0];
  }
  @override
  Widget build(BuildContext context) {
   
     const border=OutlineInputBorder(
                  borderSide: BorderSide(
                  color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
          );
    return SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text('Shoes\nCollection',
                              style:Theme.of(context).textTheme.titleLarge,
                              ),
                ),
              // expanded says take as much width as possible
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',   
                  prefixIcon: Icon(Icons.search),
                  border: border,
                  // agar direct likh dete toh wo by default wala color
                  // leta, kyuki hmne use enable toh kiya hi nahi naa
                  enabledBorder: border,
                  focusedBorder: border,
                ),
              ),  
              ),
              
            ],
              
            ),
            SizedBox(
              height: 120,
              // listbuilder takes entire height of the screen
              child: ListView.builder(
                  itemCount: filters.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index){
                    final filter=filters[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: GestureDetector(
                        onTap:(){
                          setState(() {
                            selectedFilter=filter;
                          });
                          
                        } ,
                        child: Chip(
                          backgroundColor:selectedFilter==filter? Theme.of(context).colorScheme.primary: Color.fromRGBO(245, 247, 249, 1),
                          side: const BorderSide(
                            color: Color.fromRGBO(245, 247, 249, 1),
                          ),
                          label: Text(filter),
                          labelStyle:TextStyle(
                            fontSize: 16,
                          ) ,
                          padding: EdgeInsets.symmetric(horizontal:20,vertical: 15, ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                         ),
                      ),
                    );
                  },
                  
                  ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context,constraints){
                  if(constraints.maxWidth>1080){
                    return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.75 ,
                ),
               itemBuilder: (context,index){
                  final product=products[index];
                  return GestureDetector(
                   onTap: () => {
                    // push replacement se wapas nahi aa payege
                    // navigator same theme ke jaisa kaam karta hai
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder:(context){
                          return ProductDetailsPage(product: product);
                        }, 
                      ),
                    ),
                   },
                   
                  child: ProductCard(
                    title: product['title'] as String,
                    price: product['price'] as double,
                    image: product['imageUrl'] as String,  
                    backgroundColor: index.isEven?const Color.fromRGBO(216, 240,253,1):const Color.fromRGBO(245, 247,249,1),                
                                      
                  ),
                );
               },
               );
                  }
                  else{
                      return  ListView.builder(
              itemCount: products.length,
              itemBuilder: (context,index){
                final product=products[index];
                return GestureDetector(
                   onTap: () => {
                    // push replacement se wapas nahi aa payege

                    // navigator same theme ke jaisa kaam karta hai
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder:(context){


                          return ProductDetailsPage(product: product);
                        }, 
                      ),
                    ),
                   },
                   
                  child: ProductCard(
                    title: product['title'] as String,
                    price: product['price'] as double,
                    image: product['imageUrl'] as String,  
                    backgroundColor: index.isEven?const Color.fromRGBO(216, 240,253,1):const Color.fromRGBO(245, 247,249,1),                
                    
                  ),
                );
              },
             );
                  }
                }
                ),
                ),
           
          ],
        ),
      );
  }
}