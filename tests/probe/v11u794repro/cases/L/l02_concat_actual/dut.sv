module c(input [1:0] a, output b);
  assign b = a[0];
endmodule
module top;
  if (1) begin : g
    c u(.a({x, y}), .b(z));
  end
endmodule
