module top(input logic d);
  generate
    initial begin $display("%b", d); end
  endgenerate
endmodule
