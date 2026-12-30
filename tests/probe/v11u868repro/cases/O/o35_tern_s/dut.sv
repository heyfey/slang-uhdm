module top(output [7:0] y);
  assign y[3:0] = 1 ? 2 : 3;
endmodule
