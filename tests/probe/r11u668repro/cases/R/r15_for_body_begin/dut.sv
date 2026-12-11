module top (input logic [3:0] a, output logic [3:0] q);
  generate
    always_comb
      for (int k = 0; k < 4; k++) begin
        q[k] = a[k];
      end
  endgenerate
endmodule
