module top(input logic [3:0] din, output logic [3:0] q, output logic [3:0] r);
  for (genvar gi = 0; gi < 4; gi++) begin : ga
    always_comb begin : pr
      logic tv;
      tv = din[gi];
      q[gi] = tv;
    end
  end
  for (genvar gj = 0; gj < 4; gj++) begin : gb
    always_comb begin : pr
      logic tv;
      tv = ~din[gj];
      r[gj] = tv;
    end
  end
endmodule
