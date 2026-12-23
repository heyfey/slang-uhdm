typedef logic [3:0] T;
module sub #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [11:0] y, input logic [7:0] z, output logic o, p);
  sub #(.N(3)) u(.x(y), .o(o));
  sub v(.x(z), .o(p));
endmodule
