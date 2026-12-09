package p;
typedef logic [7:0] ptd_t;
typedef enum {PA, PB} pen_t;
class other;
endclass
class pol;
  typedef enum ptd_t {A, B} rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
