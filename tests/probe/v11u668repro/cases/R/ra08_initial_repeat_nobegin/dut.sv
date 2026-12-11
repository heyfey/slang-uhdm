module top(output logic q);
  generate
    initial repeat (2) q = 1'b0;
  endgenerate
endmodule
