module top(input a, input [15:0] v, output y);
  parameter S = "ABC";
  localparam integer SR = S;
  foo u1(SR, y, a);
endmodule
