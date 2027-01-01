module dut_top(output [3:0] ad, input [3:0] d, input [3:0] bd);
  for (genvar i = 0; i < 2; i++) begin : b
    and sw [1:0] (ad[2*i+1:2*i], d[2*i+1:2*i], bd[1:0]);
  end
endmodule
