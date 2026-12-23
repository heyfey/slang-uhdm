package p;
typedef logic [7:0] ptd_t;
class other;
endclass
class pol;
  typedef enum int {A, B} rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
