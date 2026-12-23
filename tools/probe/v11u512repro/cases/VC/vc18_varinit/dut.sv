module top(input logic [3:0] a, b);
  logic [1:0] v = {a, b}[4:3];
endmodule
