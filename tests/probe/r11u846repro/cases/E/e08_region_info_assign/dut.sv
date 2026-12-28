module m(input logic a, output logic o);
  generate
    $info("x");
    assign o = a;
  endgenerate
endmodule
