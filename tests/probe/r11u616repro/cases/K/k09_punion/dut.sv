package p;
typedef logic [7:0] ptd_t;
class other;
endclass
class pol;
  typedef union packed { logic [1:0] a; bit [1:0] b; } rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
