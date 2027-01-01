module dut_top #(parameter N = 4) (output [3:0] ad, input [3:0] d, input [3:0] bd);
  pmos sw [1:0] (ad[N-1:N-2], d[1:0], bd[1:0]);
endmodule
