module top(output [7:0] o);
  parameter A0 = ~(8'd5);
  assign o = A0;
endmodule
