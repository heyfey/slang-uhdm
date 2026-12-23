localparam int W = 4;
typedef logic [W-1:0] T;
module child(input logic [7:0] y, output logic o);
  T [1:0] x;
  assign x = y;
  assign o = x[0][0];
endmodule
module top(input logic [7:0] y, output logic [1:0] o);
  child u0(.y(y), .o(o[0]));
  child u1(.y(y), .o(o[1]));
endmodule
