package p;
typedef logic [7:0] ptd_t;
typedef enum {PA, PB} pen_t;
class other;
endclass
class pol;
  typedef struct packed { logic a; } rs_t[2];
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
