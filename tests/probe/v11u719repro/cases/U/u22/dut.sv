package pk;
  parameter int W = 5;
  typedef struct { real r; bit [W-1:0] data; } ps_t;
endpackage
typedef pk::ps_t a1_t;
module top;
  a1_t v;
endmodule
