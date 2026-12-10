module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { t_t x; logic [1:0] k; } u_t;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  u_t y;
  r_t r;
  assign y = '{x: '{m: a, s: 1'b1}, k: 2'b01};
  assign r = '{a: y.x.m, w: d};
  assign o = r;
endmodule
