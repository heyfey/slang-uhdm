module c(input [3:0] a, output [3:0] b);
  assign b = a;
endmodule
module top;
  if (1) begin : g
    c u(.a(x), .b(y));
  end
endmodule
