typedef logic [3:0] T;
module top #(parameter int N = 2)(input logic [7:0] y, output T [N-1:0] x);
  assign x = y;
endmodule
