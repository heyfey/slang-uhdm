module top(output [7:0] o);
  parameter [7:0] A0 = ~(4'b1010);
  assign o = A0;
endmodule
