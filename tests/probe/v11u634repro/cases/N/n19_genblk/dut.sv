`define HI 7
module top(output logic [7:0] o);
  for (genvar gi = 0; gi < 2; gi++) begin : gl
    logic [7:0] fa;
    assign fa = '0;
  end
  assign o = gl[1].fa[`HI:0];
endmodule
