typedef struct { real r; bit [7:0] data; } us_t;
nettype us_t n1_t;
nettype n1_t n2_t;
nettype n2_t n3_t;
module child (input n3_t i, output n2_t o);
endmodule
module top;
  n3_t a;
  n2_t b;
  for (genvar k = 0; k < 2; k++) begin : g
    child c (.i(a), .o(b));
  end
endmodule
