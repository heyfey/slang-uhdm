module top (input logic a, output logic q);
  generate
    always_comb
      if (a) begin
        q = 1'b1;
      end else
        q = 1'b0;
  endgenerate
endmodule
