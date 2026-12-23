localparam int W = 4;
typedef bit [W-1:0] T;
module top(input logic [7:0] y, output logic o);
  T [1:0] v;
  assign v = y;
  assign o = v[0][0];
endmodule
