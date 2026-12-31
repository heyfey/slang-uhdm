// K3: a class extends a specialization of a declared class (the base: the extends is written)
class bar #(int W = 1);
endclass
class c extends bar #(8);
  int x;
endclass
