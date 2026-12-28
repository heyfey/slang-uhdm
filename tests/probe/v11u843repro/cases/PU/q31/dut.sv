module top(output [7:0] o);
  parameter B = 4'b1010;
  parameter A0 = ^B;
  assign o = A0;
endmodule
