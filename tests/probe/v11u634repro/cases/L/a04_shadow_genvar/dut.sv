module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      int gi;
      gi = 1;
      q[gi] = din[gi];
    end
  end
endmodule
