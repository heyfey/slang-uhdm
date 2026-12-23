package p;
class pol #(type T = int);
  typedef int rs_t;
endclass
class rec;
  pol#()::rs_t m;
endclass
endpackage
