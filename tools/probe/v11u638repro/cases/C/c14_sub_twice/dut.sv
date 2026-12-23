localparam int W = 4;
typedef logic [W-1:0] T;
module sub(input T [1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [7:0] y, output logic [1:0] o);
  sub u0 (.x(y), .o(o[0]));
  sub u1 (.x(y), .o(o[1]));
endmodule
