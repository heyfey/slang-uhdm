module m #(parameter int D = 0, parameter type T = logic) (input logic c, output logic o);
  T [D-1:0] v;
  always_ff @(posedge c) v <= '0;
  assign o = ^v;
endmodule
module top (input logic c, output logic o);
  m #(.D(4), .T(logic [15:0])) u (.c(c), .o(o));
endmodule
