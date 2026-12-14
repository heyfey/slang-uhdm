package pk;
  typedef struct { real r; bit [7:0] data; } ps_t;
endpackage
import pk::*;
typedef ps_t a1_t;
module top;
  a1_t v;
endmodule
