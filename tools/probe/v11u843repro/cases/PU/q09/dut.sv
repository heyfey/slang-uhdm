module top(output [7:0] o);
  parameter A0 = ~(4'b1010 & 4'b0110);
  assign o = A0;
endmodule
