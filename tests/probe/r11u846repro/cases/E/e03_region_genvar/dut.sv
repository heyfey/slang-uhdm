module m(input logic a, output logic o);
  assign o = a;
  generate
    genvar i;
  endgenerate
endmodule
