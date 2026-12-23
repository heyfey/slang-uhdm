module dut #(parameter int W = 8, parameter int V = 4) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic [2:0] n; } t_t;
  typedef struct packed { logic [W-1:0] a; logic [V-1:0] b; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, n: d[2:0]};
  assign r = '{a: x.m, b: x.n};
  assign o = r;
endmodule
