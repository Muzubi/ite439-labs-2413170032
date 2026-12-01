class Product {
    //fields
    final String id;
    final String name;
    final double price;
    final int stock;


    Product({
        required this.id,
        required this.name,
        required this.price,
        this.stock = 0,
    });

    String shippingLabel(){
        return price >=1000 ? 'ส่งฟรี' :'ค่าส่ง 50 บาท';
    }
    //toString() method
    @override
    /*String toString() {
        return 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
    }*/
    String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

    bool get isInStock => stock > 0;
String get priceWithVat => (price * 1.07).toStringAsFixed(2);

}//end product
class Book extends Product {
    final String author;

    Book({
        required super.id,
        required super.name,
        required super.price,
        super.stock,
        required this.author,

    });

    @override
    String toString() => 'ส่งฟรีทุกกรณี';












}//end classbook


void main() {
    final mouse = Product(id: 'p1',name: 'Lenovo', price: 590);
    final labtop = Product(id: 'p2',name: 'Asus', price: 32900, stock: 5);
    
    print(mouse.name);
    print(labtop.price);
    print(mouse.stock);

    print(mouse);
    print(labtop.shippingLabel());

    print(mouse.isInStock);
    print(labtop.priceWithVat);

    final book = Book(id: 'b1', name: 'Harry Potter', price: 450, stock: 3, author: 'J.K. Rowling');
    print(book.isInStock);
    final cart = <Product>[mouse, labtop, book];
    print(cart);
    for(final item in cart){
        print('${item.name} -> ${item.shippingLabel()}');
    }
}


