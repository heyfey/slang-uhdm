package p;
typedef logic [7:0] ptd_t;
class other;
endclass
class pol;
  typedef enum logic [2:0] {A=1, B=3} rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
