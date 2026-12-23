package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  struct packed { T f; logic g; } r;
  assign r = {i, 1'b0};
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
