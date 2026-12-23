module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      logic tv;
      tv = din[gi];
      if (tv) q[gi] = 1'b1;
      else q[gi] = 1'b0;
    end
  end
endmodule
