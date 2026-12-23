package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic, parameter int W = 1) (input T i, output logic [W-1:0] o);
  T r;
  assign r = i;
  assign o = {W{^r}};
endmodule

module dut (input logic [3:0] i, output logic [1:0] o);
  kid #(.T(pk::s_t), .W(2)) u (.i(i), .o(o));
endmodule
