typedef logic [3:0] T;
module sub #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [15:0] y, output logic [1:0] o);
  sub #(.N(2)) u0 (.x(y[7:0]), .o(o[0]));
  sub #(.N(4)) u1 (.x(y), .o(o[1]));
endmodule
