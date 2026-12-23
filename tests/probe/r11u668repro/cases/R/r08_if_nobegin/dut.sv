module top (input logic a, output logic q);
  generate
    always_comb
      if (a)
        q = 1'b1;
      else
        q = 1'b0;
  endgenerate
endmodule
