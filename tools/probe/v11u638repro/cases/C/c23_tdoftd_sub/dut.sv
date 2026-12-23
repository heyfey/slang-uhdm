localparam int W = 4;
typedef logic [W-1:0] T0;
typedef T0 T;
module sub(input T [1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [7:0] y, output logic o);
  sub u (.x(y), .o(o));
endmodule
