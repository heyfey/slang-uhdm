module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o, output logic [15:0] q);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  t_t x;
  r_t r, r2;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign r2 = '{a: x.s, w: d};
  assign o = r;
  assign q = r2;
endmodule
