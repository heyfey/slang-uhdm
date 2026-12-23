package p; typedef logic [2:0] w_t; endpackage
module sub #(parameter type T = logic) (input logic i, output logic o);
  T r;
  assign r[0] = i;
  assign r[2:1] = '0;
  assign o = r[1];
endmodule
module top (input logic i, output logic o);
  sub #(.T(p::w_t)) u (.i(i), .o(o));
endmodule
