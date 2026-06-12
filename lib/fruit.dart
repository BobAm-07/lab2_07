class Fruit {
  String fruitName;
  double pricePerKg;
  double weight;
  Fruit(this.fruitName, this.pricePerKg, this.weight);

  double calculateTotal(){
    double total = pricePerKg * weight;
    return total;
  }

  double calculateDiscount(){
    double discount = 0;
    if(calculateTotal() > 500) {
      discount = calculateTotal() * 0.1;
    }
    return discount;
  }

  double calculateNetPrice(){
    double net = calculateTotal() - calculateDiscount();
    return net;
  }
}

void main(){
  Fruit durian = Fruit('ทุเรียน', 220, 3);
  Fruit lychee = Fruit('ลิิ้นจี่',120, 5);
  Fruit mango = Fruit('มะม่วง', 150, 6);

  print(durian.calculateTotal());
  print(durian.calculateDiscount());
  print(durian.calculateNetPrice());

}

