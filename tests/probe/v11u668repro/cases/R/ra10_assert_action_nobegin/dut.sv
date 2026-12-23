module top(input logic d);
  generate
    initial assert (d) else $error("x");
  endgenerate
endmodule
