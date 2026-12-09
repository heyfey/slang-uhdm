localparam int W = 4;
typedef logic [W-1:0] T;
module sub #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [11:0] y, output logic o);
  sub #(.N(3)) u(.x(y), .o(o));
endmodule
