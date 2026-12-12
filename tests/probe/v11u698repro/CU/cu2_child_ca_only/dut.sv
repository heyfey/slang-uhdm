module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  T t;
  assign t = i;
  always_comb o = t;
endmodule
module hold #(parameter int W = 2) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [W-1:0] a; logic [1:0] b; } s_t;
  s_t r;
  always_comb r = i;
  leaf #(.T(s_t)) u (.i(r), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  hold #(.W(2)) h (.i(i), .o(o));
endmodule
