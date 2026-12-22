module top(output [7:0] o);
  parameter P = 4'b1?0?;
  assign o = P;
endmodule
