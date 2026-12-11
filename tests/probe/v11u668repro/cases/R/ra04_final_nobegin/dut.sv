module top(input logic d);
  generate
    final $display("%b", d);
  endgenerate
endmodule
