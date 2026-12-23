module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  t_t x [2];
  r_t r;
  assign x[0] = '{m: a, s: 1'b1};
  assign x[1] = '{m: a, s: 1'b0};
  assign r = '{a: x[1].m, w: d};
  assign o = r;
endmodule
