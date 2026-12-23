package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule
module mid (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule

module dut (input logic [3:0] i, output logic [2:0] o);
  mid m0 (.i(i), .o(o[0]));
  mid m1 (.i(i), .o(o[1]));
  assign o[2] = 0;
endmodule
