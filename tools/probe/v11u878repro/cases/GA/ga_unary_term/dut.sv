module dut_top(output [3:0] ad, input [3:0] d, input [3:0] bd);
  and sw [3:0] (ad, ~d, bd);
endmodule
