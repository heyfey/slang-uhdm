module m(input logic a, output logic o);
  generate
    if (1) begin : g
      logic w;
    end
  endgenerate
  assign o = a;
  generate
  endgenerate
endmodule
