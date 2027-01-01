module dut_top #(parameter P = 4) (inout [3:0] ad, inout [3:0] bd, input [3:0] d, input en, input en2);
  pmos sw [3:0] ({ad[1:0], bd[1:0]}, d, en);
endmodule
