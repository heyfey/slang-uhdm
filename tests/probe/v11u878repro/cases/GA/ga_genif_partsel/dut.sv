module dut_top #(parameter G = 1) (output [3:0] ad, input [3:0] d, input [3:0] bd);
  if (G) begin : gb and sw [1:0] (ad[1:0], d[3:2], bd[1:0]); end
endmodule
