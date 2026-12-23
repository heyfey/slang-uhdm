package p;
class other;
endclass
class pol;
  typedef enum bit [1:0] {A, B} rs_t;
endclass
class rec;
  pol::rs_t m[$];
endclass
endpackage
