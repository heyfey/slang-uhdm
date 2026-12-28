module top(output [7:0] o);
  parameter A0 = ~{2{2'b10}};
  assign o = A0;
endmodule
