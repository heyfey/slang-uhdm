module m(input logic a, output logic o);
  assign o = a;
  generate
    if (1) begin : g
      $info("x");
    end
  endgenerate
endmodule
