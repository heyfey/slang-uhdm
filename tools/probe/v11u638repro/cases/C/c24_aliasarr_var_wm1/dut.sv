localparam int W = 4;
typedef logic [W-1:0] T;
typedef T [1:0] U;
module top(input logic [15:0] y, output logic o);
  U [1:0] v;
  assign v = y;
  assign o = v[0][0][0];
endmodule
