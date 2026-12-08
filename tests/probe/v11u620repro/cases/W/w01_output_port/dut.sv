package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage
module kid #(parameter type T = logic) (input logic [3:0] i, output T q, output logic o);
  assign q = i;
  assign o = ^q;
endmodule

module dut (input logic [3:0] i, output logic o);
  pk::s_t q;
  kid #(.T(pk::s_t)) u (.i(i), .q(q), .o(o));
endmodule
