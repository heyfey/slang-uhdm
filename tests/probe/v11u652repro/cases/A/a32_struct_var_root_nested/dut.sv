module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { t_t in; logic z; } o_t;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  o_t x;
  r_t r;
  assign x = '{in: '{m: a, s: 1'b1}, z: 1'b0};
  assign r = '{a: x.in.m, w: d};
  assign o = r;
endmodule
