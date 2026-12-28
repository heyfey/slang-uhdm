module top(output [7:0] o);
  parameter A = ~4'b1010;
  parameter A0 = ~A;
  assign o = A0;
endmodule
