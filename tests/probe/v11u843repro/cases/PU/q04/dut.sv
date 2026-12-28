module top(output [7:0] o);
  parameter A0 = ~{2'b10, 2'b01};
  assign o = A0;
endmodule
