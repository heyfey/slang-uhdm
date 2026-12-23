package p;
typedef logic [7:0] ptd_t;
class other;
endclass
class pol;
  typedef struct packed { logic a; } rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
