typedef logic [3:0] T;
module sub #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [7:0] y, output logic [1:0] o);
  sub #(.N(2)) u[1:0] (.x({y, y}), .o(o));
endmodule
