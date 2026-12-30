package pk; localparam Q = 5; endpackage
module top(output [7:0] y);
  assign y[3:0] = pk::Q + 1;
endmodule
