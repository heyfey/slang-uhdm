package p;
typedef logic [7:0] ptd_t;
typedef enum {PA, PB} pen_t;
class other;
endclass
class pol;
  localparam int W = 5;
  typedef logic [W-1:0] rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
