module sub #(parameter type T = logic)
  (input T [1:0] i, output logic o);
  assign o = i[0][0];
endmodule
module top(input logic [3:0] i, output logic o);
  sub #(.T(logic [1:0])) u(.i(i), .o(o));
endmodule
