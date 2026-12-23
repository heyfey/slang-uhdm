module child #(parameter int W = 8) (input logic [W+7:0] p, output logic [15:0] o);
  assign o = p;
endmodule
module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  t_t x;
  assign x = '{m: a, s: 1'b1};
  child #(.W(W)) u (.p(r_t'('{a: x.m, w: d})), .o(o));
endmodule
