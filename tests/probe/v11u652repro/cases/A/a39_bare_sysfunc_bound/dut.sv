module dut (input logic [4:0] a, input logic [6:0] d, output logic [14:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [$bits(d):0] a; logic [6:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
