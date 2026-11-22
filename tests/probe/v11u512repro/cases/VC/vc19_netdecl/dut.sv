module top(input logic [3:0] a, b);
  wire [1:0] w = {a, b}[4:3];
endmodule
