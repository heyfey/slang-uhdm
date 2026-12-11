module top(input logic d);
  generate
    final begin $display("%b", d); end
  endgenerate
endmodule
