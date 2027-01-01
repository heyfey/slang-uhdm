module dut_top #(parameter G = 1) (output [3:0] ad, input [3:0] d, input [3:0] bd);
  and sw [3:0] (ad, {d[1:0], bd[1:0]}, bd);
endmodule
