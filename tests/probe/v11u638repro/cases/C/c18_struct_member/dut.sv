localparam int W = 4;
typedef logic [W-1:0] T;
typedef struct packed { T [1:0] m; } S;
module top(input S x, output logic o);
  assign o = x.m[0][0];
endmodule
