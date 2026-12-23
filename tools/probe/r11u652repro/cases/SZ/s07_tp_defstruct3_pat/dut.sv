typedef struct packed { logic [2:0] m; } d_t;
module wrap #(parameter type T = d_t) (input T p, input logic [7:0] d, output logic [12:0] o);
  typedef struct packed { logic [4:0] a; logic [7:0] w; } r_t;
  r_t r;
  assign r = '{a: p.m, w: d};
  assign o = r;
endmodule
module dut (input logic [4:0] a, input logic [7:0] d, output logic [12:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  t_t x;
  assign x = '{m: a, s: 1'b1};
  wrap #(.T(t_t)) u (.p(x), .d(d), .o(o));
endmodule
