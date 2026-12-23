module top(input logic [7:0] din, output logic [7:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      logic [1:0] tv;
      tv = din[gi*2 +: 2];
      q[gi*2 +: 2] = {tv[0], tv[1]};
    end
  end
endmodule
