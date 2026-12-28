module top(output [7:0] o);
  parameter A0 = &{2'b11, 2'b11};
  assign o = A0;
endmodule
