class Drink {
  String drinkName;
  double pricePerCup;
  double quantity;

  Drink(this.drinkName, this.pricePerCup, this.quantity);

  double calculateTotal(){
    double total = pricePerCup * quantity;
    return total;
  }

  double calculateDiscount(){
    double discount = 0;
    if(quantity > 5){
      discount = calculateTotal() * 0.15;
    }
    return discount;
  }

  double calculateNetPrice(){
    double net = calculateTotal() - calculateDiscount();
    return net;
  }
}

void main(){
  Drink thaitea = Drink('ชาไทย', 45, 6);
  Drink greentea = Drink('ชาดขียว', 35, 3);
  Drink coffee = Drink('กาแฟ', 20, 8);

  print(thaitea.calculateTotal());
  print(thaitea.calculateDiscount());
  print(thaitea.calculateNetPrice());
}