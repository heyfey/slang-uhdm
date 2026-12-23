localparam int W = 4;
typedef logic [W-1:0] T;
typedef T [1:0] U;
module top(input U [1:0] x, output logic o);
  assign o = x[0][0][0];
endmodule
