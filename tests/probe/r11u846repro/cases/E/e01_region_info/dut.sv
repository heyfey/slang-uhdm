module m(input logic a, output logic o);
  assign o = a;
  generate
    $info("x");
  endgenerate
endmodule
