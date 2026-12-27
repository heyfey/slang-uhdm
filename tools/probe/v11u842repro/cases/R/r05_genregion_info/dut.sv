module top(output logic o);
  assign o = 1'b0;
  generate
    $info("x");
  endgenerate
endmodule
