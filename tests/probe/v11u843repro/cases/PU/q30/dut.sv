module top(output [7:0] o);
  parameter A0 = !(4'b1x0z);
  assign o = A0;
endmodule
