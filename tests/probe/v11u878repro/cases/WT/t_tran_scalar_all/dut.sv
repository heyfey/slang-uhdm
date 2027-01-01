module dut_top #(parameter P = 4) (inout [3:0] ad, inout [3:0] bd, input [3:0] d, input en, input en2);
  tran sw [3:0] (ad, en2);
endmodule
