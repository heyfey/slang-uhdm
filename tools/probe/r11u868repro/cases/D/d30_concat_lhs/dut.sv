module top(output [7:0] y);
  logic [3:0] a, b;
  assign {a, b} = 2*3;
  assign y = {a, b};
endmodule
