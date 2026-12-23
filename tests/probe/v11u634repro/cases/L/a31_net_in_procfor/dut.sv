module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    wire nw;
    assign nw = din[gi];
    always_comb begin : pr
      q[gi] = 1'b0;
      for (int k = 0; k < 2; k++) q[gi] = q[gi] ^ nw;
    end
  end
endmodule
