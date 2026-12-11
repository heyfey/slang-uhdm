module top(input logic d);
  generate
    initial assert (d) else begin $error("x"); end
  endgenerate
endmodule
