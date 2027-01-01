module dut_top (inout [3:0] ad, input [3:0] d, input en);
  for (genvar i = 0; i < 3; i++) begin : gf
    pmos sw [3:0] (ad, d, en);
  end
endmodule
