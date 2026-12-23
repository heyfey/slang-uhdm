package p;
class other;
endclass
class pol;
  typedef enum {A, B} rs_t;
endclass
class rec;
  pol::rs_t m[$];
endclass
endpackage
