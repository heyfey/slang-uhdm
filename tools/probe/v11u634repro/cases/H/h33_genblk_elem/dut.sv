module top(input logic [3:0] wv, output logic o);
  for (genvar gi = 0; gi < 2; gi++) begin : gl
    logic [3:0] fa;
  end
  always_comb gl[1].fa[3:0] = wv;
  assign o = 1'b0;
endmodule
