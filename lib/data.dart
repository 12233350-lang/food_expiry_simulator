double getBase(String food, String storage) {
  if (food == 'Milk' && storage == 'Fridge') return 7;
  if (food == 'Milk' && storage == 'Room') return 1;

  if (food == 'Bread' && storage == 'Fridge') return 7;
  if (food == 'Bread' && storage == 'Room') return 3;

  if (food == 'Chicken' && storage == 'Fridge') return 2;
  if (food == 'Chicken' && storage == 'Room') return 0.3;

  if (food == 'Cheese' && storage == 'Fridge') return 14;
  if (food == 'Cheese' && storage == 'Room') return 1;

  if (food == 'Fish' && storage == 'Fridge') return 1;
  if (food == 'Fish' && storage == 'Room') return 0.2;

  if(food == 'Meat'  && storage == 'Fridge') return 3;
  if(food == 'Meat'  && storage == 'Room') return 1;

  return 1;
}
