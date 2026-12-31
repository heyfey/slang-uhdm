// K3: a class extends a typedef of a declared class
class bar;
endclass
typedef bar bar_t;
class c extends bar_t;
  int x;
endclass
