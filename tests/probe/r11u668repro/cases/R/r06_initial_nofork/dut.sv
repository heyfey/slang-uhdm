module top (output logic q, output logic r);
  generate
    initial
      q = 1'b0;
  endgenerate
  assign r = 1'b1;
endmodule
