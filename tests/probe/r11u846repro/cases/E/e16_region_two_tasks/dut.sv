module m(input logic a, output logic o);
  assign o = a;
  generate
    $info("x");
    $warning("y");
  endgenerate
endmodule
