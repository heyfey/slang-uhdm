package p; typedef logic [2:0] w_t; endpackage
module sub #(parameter type T = logic) (input logic [3:0] i, output logic [3:0] o);
  assign o = T'(i);
endmodule
module top (input logic [3:0] i, output logic [3:0] o);
  sub #(.T(p::w_t)) u (.i(i), .o(o));
endmodule
