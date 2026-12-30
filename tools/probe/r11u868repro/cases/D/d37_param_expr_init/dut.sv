module top(output [7:0] y);
  localparam P = 2*3;
  assign y[1] = P/2;
endmodule
