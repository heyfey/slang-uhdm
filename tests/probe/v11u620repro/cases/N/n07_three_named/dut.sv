package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type A = logic, parameter int W = 1, parameter type T = logic) (input T i, input A j, output logic [W-1:0] o);
  T r;
  assign r = i;
  assign o = {W{^r ^ ^j}};
endmodule

module dut (input logic [3:0] i, output logic [1:0] o);
  kid #(.A(pk::d_t), .W(2), .T(pk::s_t)) u (.i(i), .j(i), .o(o));
endmodule
