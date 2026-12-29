module top(input [1:0] a, input c, output [3:0] z);
  logic [3:0] m [4];
  assign z = m[a];
  always @(*)
    if (c) m[a] = 4'd1;
endmodule
