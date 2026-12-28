module top(output [7:0] o);
  parameter A0 = |(4'd3 + 4'd4);
  assign o = A0;
endmodule
