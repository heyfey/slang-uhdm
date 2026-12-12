package pk; typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t; endpackage
module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  always_comb o = i;
endmodule
module hold (input logic [3:0] i, output logic [3:0] o);
  pk::s_t r;
  assign r = i;
  leaf #(.T(pk::s_t)) u (.i(r), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  hold h (.i(i), .o(o));
endmodule
