module top(input logic [3:0] sv, output logic [7:0] q [2]);
  for (genvar gi = 0; gi < 2; gi++) begin : g
    always_comb begin
      q[gi] = 8'(sv);
    end
  end
endmodule
