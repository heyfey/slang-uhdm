module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    logic nw [2];
    assign nw[0] = din[gi];
    assign nw[1] = din[gi];
    always_comb begin : pr
      q[gi] = 1'b0;
      for (int k = 0; k < 2; k++) q[gi] = q[gi] ^ nw[k];
    end
  end
endmodule
