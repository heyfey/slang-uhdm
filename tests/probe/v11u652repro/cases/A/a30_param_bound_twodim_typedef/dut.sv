module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef logic [1:0][W/2-1:0] w_t;
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { w_t a; logic [7:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
