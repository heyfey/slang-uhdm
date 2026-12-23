module dut (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef enum int { Z0, Z1, Z7 = 7 } z_t;
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [Z7+0:0] a; logic [7:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
