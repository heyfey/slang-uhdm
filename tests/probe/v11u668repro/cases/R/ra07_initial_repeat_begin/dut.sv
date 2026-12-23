module top(output logic q);
  generate
    initial repeat (2) begin q = 1'b0; end
  endgenerate
endmodule
