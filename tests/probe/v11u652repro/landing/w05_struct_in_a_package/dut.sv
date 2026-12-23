package p;
  parameter int W = 8;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
endpackage
module dut (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  t_t x;
  p::r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
