module top(input logic [3:0] din, output int q [4]);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      int cnt;
      cnt = din[gi] + 3;
      q[gi] = cnt + 1;
    end
  end
endmodule
