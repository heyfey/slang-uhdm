module top(input logic en, input logic d, output logic q);
  generate
    always_latch if (en) begin q = d; end
  endgenerate
endmodule
