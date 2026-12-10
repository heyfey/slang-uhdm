module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef union packed { logic [W-1:0] u1; logic [7:0] u2; } u_t;
  typedef struct packed { u_t a; logic [7:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
