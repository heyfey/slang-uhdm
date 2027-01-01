module dut_top #(parameter P = 4) (inout [3:0] ad, inout [3:0] bd, input [3:0] d, input en, input en2);
  pmos sa [3:0] (ad, d, en), sb [3:0] (bd, d, en2);
endmodule
