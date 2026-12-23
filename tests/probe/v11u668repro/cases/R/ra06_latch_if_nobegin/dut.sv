module top(input logic en, input logic d, output logic q);
  generate
    always_latch if (en) q = d;
  endgenerate
endmodule
