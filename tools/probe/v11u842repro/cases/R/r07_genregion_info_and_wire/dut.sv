module top(output logic o);
  generate
    $info("x");
    assign o = 1'b0;
  endgenerate
endmodule
