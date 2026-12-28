module top(output [7:0] o);
  parameter A0 = ~(~4'b1100);
  assign o = A0;
endmodule
